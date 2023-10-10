From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: mergeable log configuration
Date: Tue, 10 Oct 2023 09:28:42 +0000
Message-ID: <260008.rc1352003661@nixpkgs.nixlore.dev>
In-Reply-To: <260008.rc1350719840@nixpkgs.nixlore.dev>
References: <260008@nixpkgs.nixlore.dev> <260008.rc1350719840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260008#discussion_r1352003661
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1008,6 +1042,8 @@ in {
>      # default them, so they are additive
>      services.matrix-synapse.extras = defaultExtras;
>  
> +    services.matrix-synapse.log = defaultCommonLogConfig;

Yeah, I considered doing something like that, but I'm not sure if that's too much magic (it would be less of an issue if we didn't nested attribute sets here IMHO).

What do the others think?
