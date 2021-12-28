From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quake: init 0.3.0
Date: Tue, 28 Dec 2021 02:33:25 +0000
Message-ID: <152339.rc775699816@nixpkgs.nixlore.dev>
In-Reply-To: <152339.rc775620133@nixpkgs.nixlore.dev>
References: <152339@nixpkgs.nixlore.dev> <152339.rc775620133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152339#discussion_r775699816
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1863,6 +1863,8 @@ with pkgs;
>  
>    passExtensions = recurseIntoAttrs pass.extensions;
>  
> +  quake = callPackage ../applications/misc/quake { };

Thanks for reply, for avoid ambiguity, I will use org's name as prefix, `inherd-quake`
