From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Sat, 29 May 2021 23:04:44 +0000
Message-ID: <124589.rc641993588@nixpkgs.nixlore.dev>
In-Reply-To: <124589.rc641420071@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.rc641420071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641993588
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -48,6 +48,23 @@ in
>        description = "containers.conf configuration";
>      };
>  
> +    containersConf.cniPlugins = mkOption {

Setting multiple `cni_plugin_dirs` is a bit awkward. We'd likely have to document and/or validate it anyway so this makes sense.
