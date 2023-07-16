From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Sun, 16 Jul 2023 14:51:03 +0000
Message-ID: <236274.rc1264697003@nixpkgs.nixlore.dev>
In-Reply-To: <236274.rc1264687523@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.rc1264687523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1264697003
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16902,6 +16902,9 @@ with pkgs;
>  
>    opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };
>  
> +  opensycl = callPackage ../development/compilers/opensycl { };

Thank you very much :D
it appears to work for me on linux too, which I find odd, since it specifically says something about darwin, but hey, as long as it works.
