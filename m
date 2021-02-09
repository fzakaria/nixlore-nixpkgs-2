From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseq2json: init at 2018-04-28
Date: Tue, 09 Feb 2021 11:01:32 +0000
Message-ID: <112416.rc572791185@nixpkgs.nixlore.dev>
In-Reply-To: <112416.rc572784019@nixpkgs.nixlore.dev>
References: <112416@nixpkgs.nixlore.dev> <112416.rc572784019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112416#discussion_r572791185
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29890,4 +29890,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  aseq2json = callPackage ../os-specific/linux/aseq2json {};

I was trying to figure out if that file is ordered; should have read the comment at the top instead :smile:
