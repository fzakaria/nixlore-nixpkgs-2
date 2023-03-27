From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add mod_pubsub
Date: Mon, 27 Mar 2023 00:51:18 +0000
Message-ID: <222916.rc1148688966@nixpkgs.nixlore.dev>
In-Reply-To: <222916.rc1148687160@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev> <222916.rc1148687160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916#discussion_r1148688966
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -672,6 +720,16 @@ in
> [...]
>        };
>  
> +      pubsub = mkOption {
> +        description = lib.mdDoc "Configures pubsub service";
> +        type = types.nullOr (types.submodule pubsubOpts);
> +        default = null;
> +        example = {
> +          domain = "pubsub.my-xmpp-example-host.org";

In general it would... but the entire module should be ported over to that (which I have worked on and hopefully can open a PR for at some point)... so I'm fine with leaving this the way it currently is for now because of the rest of the module.
