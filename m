From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined variable 'isPath' in pkgs/build-support/coq/meta-fetch/default.nix
Date: Thu, 18 Mar 2021 06:23:03 +0000
Message-ID: <116670.c801664261@nixpkgs.nixlore.dev>
In-Reply-To: <116670@nixpkgs.nixlore.dev>
References: <116670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116670#issuecomment-801664261
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CohenCyril Thanks for the quick fix! That seems to work - the following command succeeds (`$HOME/misc/build/nixpkgs` is where I've cloned your `fix-116670` branch:

```
$ nix-env -I nixpkgs=$HOME/misc/build/nixpkgs -i hello
installing 'hello-2.10'
```
