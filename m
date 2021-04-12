From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macs2: init at 2.2.6
Date: Mon, 12 Apr 2021 01:15:21 +0000
Message-ID: <118610.rc611276702@nixpkgs.nixlore.dev>
In-Reply-To: <118610.patch.b7763a828730@nixpkgs.nixlore.dev>
References: <118610@nixpkgs.nixlore.dev> <118610.patch.b7763a828730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118610#discussion_r611276702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/MACS2/default.nix b/pkgs/applications/science/biology/MACS2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    pythonImportsCheck = [ "MACS2" ];
> +
> +    meta = with lib; {
> +      description = "Model-based Analysis for ChIP-Seq";
> +      license = licenses.bsd3;
> +      maintainers = with maintainers; [ gschwartz ];
> +      platforms = platforms.linux;
> +  };

Please intent with 2 spaces per level like the editor config suggests.
