From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: new at 1.2.0
Date: Wed, 19 Aug 2020 07:02:57 +0000
Message-ID: <95662.rc472782507@nixpkgs.nixlore.dev>
In-Reply-To: <95662.rc472567729@nixpkgs.nixlore.dev>
References: <95662@nixpkgs.nixlore.dev> <95662.rc472567729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95662#discussion_r472782507
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24521,6 +24521,8 @@ in
>  
>    nxengine-evo = callPackage ../games/nxengine-evo { };
>  
> +  oci-seccomp-bpf-hook = callPackage ../applications/virtualization/oci-seccomp-bpf-hook/default.nix { };

Yep, fixed :+1:
