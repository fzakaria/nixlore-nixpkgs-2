From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqtt_cpp: init at 13.2.1
Date: Tue, 25 Jul 2023 14:34:26 +0000
Message-ID: <245042.rc1273645345@nixpkgs.nixlore.dev>
In-Reply-To: <245042.patch.a95c1c82d32d@nixpkgs.nixlore.dev>
References: <245042@nixpkgs.nixlore.dev> <245042.patch.a95c1c82d32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245042#discussion_r1273645345
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10509,6 +10509,8 @@ with pkgs;
>  
>    mkpasswd = hiPrio (callPackage ../tools/security/mkpasswd { });
>  
> +  mqtt_cpp = callPackage ../development/libraries/mqtt_cpp { };

I believe the letter `q` comes much after the letter `k`, please sort it correctly.
