From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Tue, 20 Oct 2020 08:06:09 +0000
Message-ID: <101083.rc508292966@nixpkgs.nixlore.dev>
In-Reply-To: <101083.rc508065730@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.rc508065730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r508292966
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -94,6 +94,8 @@ in
>  
>    genericUpdater = callPackage ../common-updater/generic-updater.nix { };
>  
> +  unstableUpdater = callPackage ../common-updater/unstable-updater.nix { };

I based the name on genericUpdater. Should I rename that one too or is it too late?
