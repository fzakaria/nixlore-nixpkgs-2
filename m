From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_passerine:_0.9.2_=E2=86=92_0.9.3?=
Date: Tue, 14 Dec 2021 08:17:44 +0000
Message-ID: <147821.rc768410222@nixpkgs.nixlore.dev>
In-Reply-To: <147821.patch.7a065b79f2c4@nixpkgs.nixlore.dev>
References: <147821@nixpkgs.nixlore.dev> <147821.patch.7a065b79f2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147821#discussion_r768410222
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/passerine/default.nix b/pkgs/development/compilers/passerine/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.9.3";
>  
>    src = fetchFromGitHub {
>      owner = "vrtbl";
>      repo = "passerine";
> -    rev = "dd8a6f5efc5dcb03d45b102f61cc8a50d46e8e98";
> -    sha256 = "sha256-/QzqKLkxAVqvTY4Uft1qk7nJat6nozykB/4X1YGqu/I=";
> +    rev = "30757a528c1656c15ed3403d355d2b9dee028991";

Maybe we can reuse version again?

```suggestion
    rev = "v${version}";
```
