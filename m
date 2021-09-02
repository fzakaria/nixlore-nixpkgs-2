From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] neo4j: 3.5.14 -> 4.3.3
Date: Thu, 02 Sep 2021 10:16:10 +0000
Message-ID: <136300.rc700947453@nixpkgs.nixlore.dev>
In-Reply-To: <136300.patch.3a62c489c49a@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev> <136300.patch.3a62c489c49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300#discussion_r700947453
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -311,3 +311,5 @@ To be able to access the web UI this port needs to be opened in the firewall.
>  - Nginx will use the value of `sslTrustedCertificate` if provided for a virtual host, even if `enableACME` is set. This is useful for providers not using the same certificate to sign OCSP responses and server certificates.
>  
>  - `lib.formats.yaml`'s `generate` will not generate JSON anymore, but instead use more of the YAML-specific syntax.
> +
> +- Neo4j was updated from version 3 to version 4. See this [migration guide](https://neo4j.com/docs/upgrade-migration-guide/current/) on how to migrate your Neo4j instance.

You should run [`./nixos/doc/manual/md-to-db.sh`](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/md-to-db.sh) to convert this to docbook, see https://nixos.org/manual/nixos/unstable/#chap-contributing.
