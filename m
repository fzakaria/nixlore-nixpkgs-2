From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv fails if Gemfile uses File.read to read ruby version from .ruby-version
Date: Mon, 11 Sep 2023 22:01:21 +0000
Message-ID: <181693.c1714644703@nixpkgs.nixlore.dev>
In-Reply-To: <181693@nixpkgs.nixlore.dev>
References: <181693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181693#issuecomment-1714644703
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at this stage, I would recommend just patching Gemfile, you can do this using something like runCommand, so in your repo Gemfile is untouched
