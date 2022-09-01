From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix installer updates shell profiles for the wrong user
Date: Thu, 01 Sep 2022 00:15:13 +0000
Message-ID: <189043.c1233579393@nixpkgs.nixlore.dev>
In-Reply-To: <189043@nixpkgs.nixlore.dev>
References: <189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189043#issuecomment-1233579393
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks @virusdave! It's exciting to see all the progress that's been happening on the installer recently

> The message should innocuous in this case, as $HOME (and values derived from it, like profile locations) aren't relevant to this operation. The simplest thing to do here is to add the HOME guard to the script for this operation in the same way it's done elsewhere. I'll submit a PR for this.

I'm not seeing anything Nix-related in either my `~/.bashrc` or `~/.profile`... Is there any way this could still be messing something up there or is that likely to be a separate issue?
