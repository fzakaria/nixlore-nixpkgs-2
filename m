From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: 20220905.0 -> 20220919.0
Date: Wed, 21 Sep 2022 09:07:43 +0000
Message-ID: <192188.rc976257146@nixpkgs.nixlore.dev>
In-Reply-To: <192188.patch.072174d1b90f@nixpkgs.nixlore.dev>
References: <192188@nixpkgs.nixlore.dev> <192188.patch.072174d1b90f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192188#discussion_r976257146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -9,19 +9,27 @@
> [...]
> +  vendorSha256 = "sha256-iGLWxx/Kn1QaJTNOZcc+mwoF3ecEDOkaqmA0DH4pdgU=";
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> +  CGO_ENABLED = 0;
> +
> +  dontPatchELF = true;
> +

Why do we need this?
