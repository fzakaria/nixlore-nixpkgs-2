From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/containers: move to settings model for containersConf
Date: Wed, 07 Apr 2021 13:25:27 +0000
Message-ID: <118409.rc608650897@nixpkgs.nixlore.dev>
In-Reply-To: <118409.rc608196541@nixpkgs.nixlore.dev>
References: <118409@nixpkgs.nixlore.dev> <118409.rc608196541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118409#discussion_r608650897
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -45,23 +42,10 @@ in
>        description = "Enable the OCI seccomp BPF hook";
>      };
>  
> -    containersConf = mkOption {
> -      default = {};
> +    settings = mkOption {

@zowoq Thanks for fixing the issue here.
