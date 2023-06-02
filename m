From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitx-bin: init at 0.23
Date: Fri, 02 Jun 2023 21:30:06 +0000
Message-ID: <225130.rc1214859702@nixpkgs.nixlore.dev>
In-Reply-To: <225130.r1458496304@nixpkgs.nixlore.dev>
References: <225130@nixpkgs.nixlore.dev> <225130.r1458496304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225130#discussion_r1214859702
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitx/default.nix b/pkgs/applications/version-management/gitx/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "The best fork of the best lightweight, visual git client for macOS.";
> +    homepage = "https://gitx.github.io";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ yamashitax ];
> +  };

Can we add the `platform` attribute with its appropriate value in here?
