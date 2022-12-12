From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tox-node: 0.1.1 -> 0.2.0
Date: Mon, 12 Dec 2022 18:34:02 +0000
Message-ID: <205417.rc1046231176@nixpkgs.nixlore.dev>
In-Reply-To: <205417.rc1045841099@nixpkgs.nixlore.dev>
References: <205417@nixpkgs.nixlore.dev> <205417.rc1045841099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205417#discussion_r1046231176
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tox-node/default.nix b/pkgs/tools/networking/tox-node/default.nix
> @@ -1,42 +1,30 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };
>  
>    meta = with lib; {
>      description = "A server application to run tox node written in pure Rust";
> -    homepage = "https://github.com/tox-rs/tox-node";
> +    homepage = "https://github.com/tox-rs/tox/tox-node";

Opps, thanks. I actually meant https://github.com/tox-rs/tox/tree/master/tox_node - we have a separate readme for tox_node. But not sure, maybe just tox is better.
