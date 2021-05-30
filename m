From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Sun, 30 May 2021 00:26:30 +0000
Message-ID: <124589.rc641999366@nixpkgs.nixlore.dev>
In-Reply-To: <124589@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641999366
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22884,6 +22884,9 @@ in
>  
>    cni = callPackage ../applications/networking/cluster/cni {};
>    cni-plugins = callPackage ../applications/networking/cluster/cni/plugins.nix {};
> +  cniPlugins = recurseIntoAttrs {

I'd really prefer that we don't do this. Trying to enforce this in PRs (or needing to fix it later) isn't worth the hassle.
