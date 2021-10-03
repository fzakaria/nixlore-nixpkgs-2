From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackaudio: 1.9.17 -> 1.9.19
Date: Sun, 03 Oct 2021 00:37:31 +0000
Message-ID: <136765.rc720747550@nixpkgs.nixlore.dev>
In-Reply-To: <136765.patch.4f84eb18b12b@nixpkgs.nixlore.dev>
References: <136765@nixpkgs.nixlore.dev> <136765.patch.4f84eb18b12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136765#discussion_r720747550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
> @@ -27,13 +27,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    name = "${prefix}jack2-${version}";

```suggestion
  pname = "${prefix}jack2";
```
