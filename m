From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lklWithFirewall: init
Date: Wed, 28 Sep 2022 10:08:44 +0000
Message-ID: <192190.rc982211742@nixpkgs.nixlore.dev>
In-Reply-To: <192190.patch.502c8c158781@nixpkgs.nixlore.dev>
References: <192190@nixpkgs.nixlore.dev> <192190.patch.502c8c158781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192190#discussion_r982211742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24530,6 +24530,7 @@ with pkgs;
>    tgt = callPackage ../tools/networking/tgt { };
>  
>    lkl = callPackage ../applications/virtualization/lkl { };
> +  lklWithFirewall = callPackage ../applications/virtualization/lkl { firewallSupport = true; };

I think this is a useful addition. Can you also link in this PR to an example on how to use this feature to check nftable rules?
