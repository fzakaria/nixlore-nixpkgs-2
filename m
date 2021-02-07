From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaks: 20190914.0 -> 20201014.0
Date: Sun, 07 Feb 2021 06:08:52 +0000
Message-ID: <112258.rc571552672@nixpkgs.nixlore.dev>
In-Reply-To: <112258.patch.d2188bce6427@nixpkgs.nixlore.dev>
References: <112258@nixpkgs.nixlore.dev> <112258.patch.d2188bce6427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112258#discussion_r571552672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/swaks/default.nix b/pkgs/tools/networking/swaks/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "http://www.jetmore.org/john/code/swaks/";
>      description = "A featureful, flexible, scriptable, transaction-oriented SMTP test tool";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus;
>      maintainers = with maintainers; [];

Would you mind adding yourself as a maintainer?
