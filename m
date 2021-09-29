From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rar: init at 6.0.2
Date: Wed, 29 Sep 2021 14:13:01 +0000
Message-ID: <139829.rc718558598@nixpkgs.nixlore.dev>
In-Reply-To: <139829.rc718110623@nixpkgs.nixlore.dev>
References: <139829@nixpkgs.nixlore.dev> <139829.rc718110623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139829#discussion_r718558598
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rar/default.nix b/pkgs/tools/archivers/rar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "Utility for RAR archives";
> +    homepage = "https://www.rarlab.com/";
> +    license = licenses.unfree;

(Also, just to note, it seems this docs is out-of-date. NVIDIA drivers are set to `unfreeRedistributable` these days: https://github.com/nixos/nixpkgs/blob/4559017b7336e6b6301f05eef9aeda48f2ab9b03/pkgs/os-specific/linux/nvidia-x11/generic.nix
