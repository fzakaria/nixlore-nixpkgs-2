From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spike: 1.0.0 -> 1.1.0
Date: Wed, 30 Mar 2022 08:05:25 +0000
Message-ID: <165854.rc838238242@nixpkgs.nixlore.dev>
In-Reply-To: <165854.rc838014152@nixpkgs.nixlore.dev>
References: <165854@nixpkgs.nixlore.dev> <165854.rc838014152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165854#discussion_r838238242
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
> @@ -2,26 +2,18 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ dtc ];
>    enableParallelBuilding = true;
>  
> -  patches = [
> -    # Add missing headers to fix build.
> -    (fetchpatch {

Sorry， I forgot it. 
Removed
