From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] func: init at 1.7.0
Date: Fri, 28 Oct 2022 08:29:47 +0000
Message-ID: <197996.rc1007799769@nixpkgs.nixlore.dev>
In-Reply-To: <197996.patch.51a7e74ed810@nixpkgs.nixlore.dev>
References: <197996@nixpkgs.nixlore.dev> <197996.patch.51a7e74ed810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197996#discussion_r1007799769
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16773,6 +16773,8 @@ with pkgs;
>  
>    funnelweb = callPackage ../development/tools/literate-programming/funnelweb { };
>  
> +  func = callPackage ../applications/networking/cluster/func { };

Nitpick, but can you add it before `funnelweb`
