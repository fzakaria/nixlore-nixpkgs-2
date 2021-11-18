From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdexExtractor: init at 0.6.0
Date: Thu, 18 Nov 2021 20:15:02 +0000
Message-ID: <138704.rc752593097@nixpkgs.nixlore.dev>
In-Reply-To: <138704.rc752181497@nixpkgs.nixlore.dev>
References: <138704@nixpkgs.nixlore.dev> <138704.rc752181497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138704#discussion_r752593097
X-GitHub-Login: ambroisie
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

Ah yes, absolutely.
