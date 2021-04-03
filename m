From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: 3.12.1 -> 3.13
Date: Sat, 03 Apr 2021 00:05:40 +0000
Message-ID: <118371.rc606518900@nixpkgs.nixlore.dev>
In-Reply-To: <118371.patch.31bbd741f770@nixpkgs.nixlore.dev>
References: <118371@nixpkgs.nixlore.dev> <118371.patch.31bbd741f770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118371#discussion_r606518900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/rss2email/default.nix b/pkgs/applications/networking/feedreaders/rss2email/default.nix
> @@ -4,29 +4,16 @@ with pythonPackages;
> [...]
>    src = fetchurl {
>      url = "mirror://pypi/r/rss2email/${pname}-${version}.tar.gz";
> -    sha256 = "12w6x80wsw6xm17fxyymnl45aavsagg932zw621wcjz154vjghjr";
> +    sha256 = "09vp2y0ibv20y9yysniv6njzigif4h74pkj31l2a8xw5g19gclna";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
