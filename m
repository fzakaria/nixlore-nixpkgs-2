From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sun, 06 Feb 2022 14:27:52 +0000
Message-ID: <157197.rc800187531@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc800172506@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc800172506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r800187531
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    '';
> +
> +
> +    meta = with lib; {
> +      description = "Sampling disk usage profiler for btrfs";
> +      homepage = "https://github.com/CyberShadow/btdu";
> +      license = licenses.gpl2Only;
> +      platforms = platforms.all;

Oh yeah u right thx!
