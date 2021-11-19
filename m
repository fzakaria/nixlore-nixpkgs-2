From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jellyfish: init at 2.3.0
Date: Fri, 19 Nov 2021 12:24:31 +0000
Message-ID: <143066.rc753148932@nixpkgs.nixlore.dev>
In-Reply-To: <143066.patch.da6031deace5@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev> <143066.patch.da6031deace5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066#discussion_r753148932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33497,4 +33497,6 @@ with pkgs;
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  jellyfish = callPackage ../applications/science/biology/jellyfish {};

Please sort this entry.
