From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Mon, 19 Oct 2020 21:13:15 +0000
Message-ID: <101083.rc508065730@nixpkgs.nixlore.dev>
In-Reply-To: <101083.patch.3f20319cd19c@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.patch.3f20319cd19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r508065730
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -94,6 +94,8 @@ in
>  
>    genericUpdater = callPackage ../common-updater/generic-updater.nix { };
>  
> +  unstableUpdater = callPackage ../common-updater/unstable-updater.nix { };

We probably should make the name signal that it is git specific.
