From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] neo4j: 3.5.14 -> 4.3.3
Date: Wed, 01 Sep 2021 00:09:20 +0000
Message-ID: <136300.rc699752734@nixpkgs.nixlore.dev>
In-Reply-To: <136300.patch.b823eb22fd77@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev> <136300.patch.b823eb22fd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300#discussion_r699752734
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -113,6 +117,8 @@ in {
>      (mkRemovedOptionModule [ "services" "neo4j" "port" ] "Use services.neo4j.http.listenAddress instead.")
>      (mkRemovedOptionModule [ "services" "neo4j" "boltPort" ] "Use services.neo4j.bolt.listenAddress instead.")
>      (mkRemovedOptionModule [ "services" "neo4j" "httpsPort" ] "Use services.neo4j.https.listenAddress instead.")
> +    (mkRemovedOptionModule [ "services" "neo4j" "shell" "enabled" ] "shell.enabled was removed upstream")

should we also remove that option as well then ?
