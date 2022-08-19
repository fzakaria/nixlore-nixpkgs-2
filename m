From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskspooler: remove due to replication of ts
Date: Fri, 19 Aug 2022 18:21:14 +0000
Message-ID: <154288.rc950459482@nixpkgs.nixlore.dev>
In-Reply-To: <154288.patch.6b24a8475269@nixpkgs.nixlore.dev>
References: <154288@nixpkgs.nixlore.dev> <154288.patch.6b24a8475269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154288#discussion_r950459482
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10797,6 +10797,7 @@ with pkgs;
>    truecrack-cuda = truecrack.override { cudaSupport = true; };
>  
>    ts = callPackage ../tools/system/ts { };
> +  task-spooler = pkgs.ts;

this should go into `aliases`, not `all-packages`

also has an extra `-` that wasn't present in the original package name
