From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_2: init at 1.2.2
Date: Thu, 20 Jan 2022 00:42:36 +0000
Message-ID: <146565.rc788260675@nixpkgs.nixlore.dev>
In-Reply-To: <146565.rc762096347@nixpkgs.nixlore.dev>
References: <146565@nixpkgs.nixlore.dev> <146565.rc762096347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146565#discussion_r788260675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7935,7 +7935,7 @@ with pkgs;
>  
>    noip = callPackage ../tools/networking/noip { };
>  
> -  nomad = nomad_1_1;
> +  nomad = nomad_1_2;

Can you decide on something here? If the merge conflict is resolved we can merge this.
