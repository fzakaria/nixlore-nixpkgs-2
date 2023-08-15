From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: init at unstable-2022-08-08
Date: Tue, 15 Aug 2023 21:40:18 +0000
Message-ID: <248478.rc1295143804@nixpkgs.nixlore.dev>
In-Reply-To: <248478.rc1294859524@nixpkgs.nixlore.dev>
References: <248478@nixpkgs.nixlore.dev> <248478.rc1294859524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248478#discussion_r1295143804
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdf-sign/default.nix b/pkgs/tools/graphics/pdf-sign/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp pdf-sign pdf-create-empty $out/bin
> +    patchShebangs $out/bin
> +  '';
> +
> +  meta = {

Mmh I can understand. Since there is no strict rule on this, we can be flexible. I see many people ordering them naturally, so that's the reason why I'm requesting contributors to do so.

I won't complain if you don't want to do it, but for the sake of consistency and reproducibility, I will ask you to think twice and do it 😅
