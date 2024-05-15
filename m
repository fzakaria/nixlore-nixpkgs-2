From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-blezz: init at unstable-2022-09-07
Date: Wed, 15 May 2024 08:44:55 +0000
Message-ID: <221729.rc1601216813@nixpkgs.nixlore.dev>
In-Reply-To: <221729.rc1601132974@nixpkgs.nixlore.dev>
References: <221729@nixpkgs.nixlore.dev> <221729.rc1601132974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221729#discussion_r1601216813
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

> Thank you for the pointers, are said anti-patterns documented anywhere?

Some of them are documented here https://nix.dev/guides/best-practices.html, but that's certainly not all of them. Like `repo = pname` is not, but I've seen many others send this one elsewhere such as https://github.com/NixOS/nixpkgs/pull/303399#discussion_r1561645693
