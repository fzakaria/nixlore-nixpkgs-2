From: "qbg" <qbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathematica: 12.3.1 -> 13.0.0
Date: Sat, 18 Dec 2021 18:16:46 +0000
Message-ID: <151213.rc771851302@nixpkgs.nixlore.dev>
In-Reply-To: <151213.rc771842997@nixpkgs.nixlore.dev>
References: <151213@nixpkgs.nixlore.dev> <151213.rc771842997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151213#discussion_r771851302
X-GitHub-Login: qbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/l10ns.nix b/pkgs/applications/science/math/mathematica/l10ns.nix
> @@ -8,31 +8,34 @@ let allVersions = with lib; flip map
>    # N.B. Versions in this list should be ordered from newest to oldest.
>    [
>      {
> -      version = "12.3.1";
> +      version = "13.0.0";

I've added a commit that adds them back.
