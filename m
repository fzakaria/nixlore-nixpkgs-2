From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] selectdefaultapplication: init at unstable-2021-08-12
Date: Tue, 19 Jul 2022 10:45:36 +0000
Message-ID: <174354.rc924345401@nixpkgs.nixlore.dev>
In-Reply-To: <174354.patch.985e152050e7@nixpkgs.nixlore.dev>
References: <174354@nixpkgs.nixlore.dev> <174354.patch.985e152050e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174354#discussion_r924345401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10440,7 +10440,10 @@ with pkgs;
>  
>    seexpr = callPackage ../development/compilers/seexpr { };
>  
> +  selectdefaultapplication = libsForQt5.callPackage ../applications/misc/selectdefaultapplication { };
> +
>    semgrep = python3.pkgs.callPackage ../tools/security/semgrep { };
> +

Those are very closely related that's why there is no new line between them.
