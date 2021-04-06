From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/containers: move to settings model for containersConf
Date: Tue, 06 Apr 2021 22:02:28 +0000
Message-ID: <118409.rc608209094@nixpkgs.nixlore.dev>
In-Reply-To: <118409.rc608196541@nixpkgs.nixlore.dev>
References: <118409@nixpkgs.nixlore.dev> <118409.rc608196541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118409#discussion_r608209094
X-GitHub-Login: zowoq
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

I'd prefer that we keep containersConf so it's unambiguous. I can take a look at the error later today.
