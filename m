From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libcs50: init at 11.0.2
Date: Thu, 01 Jun 2023 15:48:14 +0000
Message-ID: <234804.rc1213358730@nixpkgs.nixlore.dev>
In-Reply-To: <234804.rc1213139278@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev> <234804.rc1213139278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804#discussion_r1213358730
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40710,4 +40710,6 @@ with pkgs;
>    isolate = callPackage ../tools/security/isolate { };
>  
>    reindeer = callPackage ../development/tools/reindeer { };
> +
> +  libcs50 = callPackage ../development/libraries/libcs50 { };

Yeah it's a bit messy sometimes, but let's try to improve reduce the entropy of the file when we can :)
