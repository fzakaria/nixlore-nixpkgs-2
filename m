From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch-curator: add type
Date: Tue, 26 Jan 2021 20:05:05 +0000
Message-ID: <110881.rc564797626@nixpkgs.nixlore.dev>
In-Reply-To: <110881.patch.772f4872cc8a@nixpkgs.nixlore.dev>
References: <110881@nixpkgs.nixlore.dev> <110881.patch.772f4872cc8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110881#discussion_r564797626
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch-curator.nix b/nixos/modules/services/search/elasticsearch-curator.nix
> @@ -32,6 +32,7 @@ let
>      curatorAction = pkgs.writeTextFile {
>        name = "action.yaml";
>        text = cfg.actionYAML;
> +      types = types.lines;

That should go on or about line 58, and it's singular `type` on the left hand side.
