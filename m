From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: Not building on unstable (x86_64)
Date: Sat, 30 Apr 2022 12:31:50 +0000
Message-ID: <170777.c1113981157@nixpkgs.nixlore.dev>
In-Reply-To: <170777@nixpkgs.nixlore.dev>
References: <170777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170777#issuecomment-1113981157
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working on unstable for me as well.

```sh
nix-shell --pure -I nixpkgs=/nix/var/nix/profiles/per-user/dave/channels/nixpkgs-unstable/ -p awscli2
```
