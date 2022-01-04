From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 1.10.3 -> 1.11.1
Date: Tue, 04 Jan 2022 20:26:15 +0000
Message-ID: <153508.rc778366361@nixpkgs.nixlore.dev>
In-Reply-To: <153508.patch.6299ff2be1e0@nixpkgs.nixlore.dev>
References: <153508@nixpkgs.nixlore.dev> <153508.patch.6299ff2be1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153508#discussion_r778366361
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -26,11 +26,11 @@ buildGoModule rec {
> [...]
>  
> -  vendorSha256 = "sha256-cQP1po9LGunFVocl4+HPs67oae2KpgyfRRB+xGVySUY=";
> +  vendorSha256 = "09rz2xv407ym71dap7f6bbqhdnqvylvbd9zg6f6h7qsb88nvyzsp";
>  
>    doCheck = false;
>  
> -  deleteVendor = true;
> +  deleteVendor = false;

Can you add a comment why this is needed?
