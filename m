From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service fails to build in pure evaluation mode (e.g. with flakes)
Date: Thu, 11 Mar 2021 12:03:52 +0000
Message-ID: <111076.c796688175@nixpkgs.nixlore.dev>
In-Reply-To: <111076@nixpkgs.nixlore.dev>
References: <111076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111076#issuecomment-796688175
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easiest way to fix it is to to copy the file represented by `${pkgs.mattermost}/config/config.json` into the nixpkgs repository and make `readFlie` use that instead.
