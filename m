From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add mod_pubsub
Date: Mon, 27 Mar 2023 00:44:03 +0000
Message-ID: <222916.rc1148687160@nixpkgs.nixlore.dev>
In-Reply-To: <222916.patch.7d5fbbcf0ae4@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev> <222916.patch.7d5fbbcf0ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916#discussion_r1148687160
X-GitHub-Login: SuperSandro2000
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

```suggestion
          domain = "pubsubxmpp.example.org";
```
