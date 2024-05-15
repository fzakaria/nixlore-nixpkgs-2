From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-blezz: init at unstable-2022-09-07
Date: Wed, 15 May 2024 07:49:50 +0000
Message-ID: <221729.rc1601132974@nixpkgs.nixlore.dev>
In-Reply-To: <221729.patch.b2b37b543e43@nixpkgs.nixlore.dev>
References: <221729@nixpkgs.nixlore.dev> <221729.patch.b2b37b543e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221729#discussion_r1601132974
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-blezz/package.nix b/pkgs/by-name/ro/rofi-blezz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "rofi-blezz";
> +  version = "unstable-2022-09-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "davatorium";
> +    repo = pname;

`repo = pname` is considered an anti-pattern.
```suggestion
    repo = "rofi-blezz";
```
