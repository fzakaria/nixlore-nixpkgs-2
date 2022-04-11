From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.16.1 -> 0.19.2
Date: Mon, 11 Apr 2022 19:53:48 +0000
Message-ID: <167639.rc847683762@nixpkgs.nixlore.dev>
In-Reply-To: <167639.patch.5fd49e35ccc4@nixpkgs.nixlore.dev>
References: <167639@nixpkgs.nixlore.dev> <167639.patch.5fd49e35ccc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167639#discussion_r847683762
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atlantis/default.nix b/pkgs/applications/networking/cluster/atlantis/default.nix
> @@ -2,21 +2,24 @@
> [...]
> -  vendorSha256 = null;
> -
> -  doCheck = false;
> +  vendorSha256 = "sha256-ux+Hw/TjeiY9VYhIQxaltZGk5CkxAab8R7kAsTaMUGc=";
>  
>    subPackages = [ "." ];
>  
> +  doInstallCheck = true;

That's a really cool feature I wasn't aware of :+1:
