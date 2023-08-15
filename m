From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparency: init at 1.5.1
Date: Tue, 15 Aug 2023 11:31:38 +0000
Message-ID: <249290.rc1294475839@nixpkgs.nixlore.dev>
In-Reply-To: <249290.rc1294472556@nixpkgs.nixlore.dev>
References: <249290@nixpkgs.nixlore.dev> <249290.rc1294472556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249290#discussion_r1294475839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apparency/default.nix b/pkgs/os-specific/darwin/apparency/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.mothersruin.com/software/Apparency/";
> +    description = "The App That Opens Apps";
> +    platforms = platforms.darwin;
> +    license = licenses.unfreeRedistributable;
> +    maintainers = with maintainers; [ Enzime ];

Noob question from a non-Darwin user: this package runs in both x86 and arm darwin?
