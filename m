From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdexExtractor: init at 0.6.0
Date: Thu, 18 Nov 2021 12:11:10 +0000
Message-ID: <138704.rc752181497@nixpkgs.nixlore.dev>
In-Reply-To: <138704.patch.3cb6cc6cf6fe@nixpkgs.nixlore.dev>
References: <138704@nixpkgs.nixlore.dev> <138704.patch.3cb6cc6cf6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138704#discussion_r752181497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vdexExtractor/default.nix b/pkgs/development/tools/vdexExtractor/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    bash ./make.sh
> +  '';
> +
> +  installPhase = ''
> +    install -D bin/vdexExtractor $out/bin/vdexExtractor
> +  '';
> +
> +  nativeBuildInputs = [

zlib is used as a library, right? Which means it goes to buildInputs.
