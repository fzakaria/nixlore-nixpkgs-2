From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Fri, 28 May 2021 09:47:15 +0000
Message-ID: <124589.rc641420071@nixpkgs.nixlore.dev>
In-Reply-To: <124589.patch.efba94935227@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.patch.efba94935227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641420071
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -48,6 +48,23 @@ in
>        description = "containers.conf configuration";
>      };
>  
> +    containersConf.cniPlugins = mkOption {

This option is not just an indirection, but serves to document the default value, abstracts away the `/bin` logic. If you have objections, I don't feel too attached to this.
