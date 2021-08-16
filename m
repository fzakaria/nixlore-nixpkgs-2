From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docs: Improved the installation instructions of the Pleroma service
Date: Mon, 16 Aug 2021 03:40:22 +0000
Message-ID: <134257.rc689221393@nixpkgs.nixlore.dev>
In-Reply-To: <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
References: <134257@nixpkgs.nixlore.dev> <134257.patch.fc26a8135e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134257#discussion_r689221393
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.xml b/nixos/modules/services/networking/pleroma.xml
> @@ -4,129 +4,194 @@
> [...]
> + </section>
> + <section xml:id="module-services-pleroma-initialize-db">
> +  <title>Initializing the database</title>
> +  <para>First, the Postgresql service must be enabled in the NixOS configuration
> +<programlisting>
> +services.postgresql = {
> +  enable = true;
> +  package = pkgs.postgresql_12;

perhaps default to 13 here ?
