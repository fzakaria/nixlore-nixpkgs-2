From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quich: init at 3.1.0
Date: Thu, 01 Apr 2021 22:30:46 +0000
Message-ID: <118286.rc605980493@nixpkgs.nixlore.dev>
In-Reply-To: <118286.patch.0d5bb58c52d4@nixpkgs.nixlore.dev>
References: <118286@nixpkgs.nixlore.dev> <118286.patch.0d5bb58c52d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118286#discussion_r605980493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30702,4 +30702,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  quich = callPackage ../tools/misc/quich { } ;

Please sort this entry.
