From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.0.16 -> 0.1.3
Date: Thu, 03 Jun 2021 14:33:26 +0000
Message-ID: <125489.rc644846841@nixpkgs.nixlore.dev>
In-Reply-To: <125489.patch.8636b19ce649@nixpkgs.nixlore.dev>
References: <125489@nixpkgs.nixlore.dev> <125489.patch.8636b19ce649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125489#discussion_r644846841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -933,7 +933,7 @@ in
>    };
>  
>    logseq = callPackage ../applications/misc/logseq {
> -    electron = electron_11;
> +    electron = electron_12;

Can we use the latest?
