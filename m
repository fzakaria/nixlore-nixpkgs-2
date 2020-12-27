From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beep: 1.3 -> 1.4.9
Date: Sun, 27 Dec 2020 15:37:50 +0000
Message-ID: <107729.rc549127119@nixpkgs.nixlore.dev>
In-Reply-To: <107729.patch.b414387e0155@nixpkgs.nixlore.dev>
References: <107729@nixpkgs.nixlore.dev> <107729.patch.b414387e0155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107729#discussion_r549127119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/beep/default.nix b/pkgs/misc/beep/default.nix
> @@ -1,25 +1,24 @@
> [...]
> -  name = "beep-1.3";
> -  src = fetchurl {
> -    url = "http://www.johnath.com/beep/beep-1.3.tar.gz";
> -    sha256 = "0bgch6jq5cahakk3kbr9549iysf2dik09afixxy5brbxk1xfzb2r";
> +stdenv.mkDerivation rec {
> +  pname = "beep";
> +  version = "1.4.9";
> +  src = fetchFromGitHub {

```suggestion
  version = "1.4.9";

  src = fetchFromGitHub {
```
