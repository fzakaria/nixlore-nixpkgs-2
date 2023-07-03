From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rtl8723bs-firmware: cleanup
Date: Mon, 03 Jul 2023 14:17:50 +0000
Message-ID: <241287.rc1250955445@nixpkgs.nixlore.dev>
In-Reply-To: <241287.r1511289905@nixpkgs.nixlore.dev>
References: <241287@nixpkgs.nixlore.dev> <241287.r1511289905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241287#discussion_r1250955445
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -23,8 +23,8 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-ZlUn7m5xgMWWIr9y/dkM/yZ2KF2LdkaxqtHsMcxAT/M=";
> +    rev = "f5924443f08e462067937a5dd0e2c19e5e1255da";
> +    hash = "sha256-kJUxVrGpczIdOqKQbgRp1xERfKP6C0SDQgWdjtSuvZ8=";

This change looks unrelated. Otherwise LGTM.
