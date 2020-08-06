From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyp2mat: init at 0.0.17
Date: Thu, 06 Aug 2020 17:22:42 +0000
Message-ID: <94765.rc466568331@nixpkgs.nixlore.dev>
In-Reply-To: <94765.rc466143336@nixpkgs.nixlore.dev>
References: <94765@nixpkgs.nixlore.dev> <94765.rc466143336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94765#discussion_r466568331
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hyp2mat/default.nix b/pkgs/applications/science/electronics/hyp2mat/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  configureFlags = [ "--enable-library" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Import Hyperlynx Boardsim files to openEMS, an open source 3D full-wave electromagnetic field solver";
> +    homepage = https://github.com/koendv/hyp2mat;
> +    license = licenses.gpl3;

Fair enough. I've made the v change now too.
