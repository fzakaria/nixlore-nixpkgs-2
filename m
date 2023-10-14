From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: mergeable log configuration
Date: Sat, 14 Oct 2023 22:47:19 +0000
Message-ID: <260008.rc1359667687@nixpkgs.nixlore.dev>
In-Reply-To: <260008.rc1350719840@nixpkgs.nixlore.dev>
References: <260008@nixpkgs.nixlore.dev> <260008.rc1350719840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260008#discussion_r1359667687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1008,6 +1042,8 @@ in {
>      # default them, so they are additive
>      services.matrix-synapse.extras = defaultExtras;
>  
> +    services.matrix-synapse.log = defaultCommonLogConfig;

I think I am fine with both options :)
