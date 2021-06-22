From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert rel notes to CommonMark
Date: Tue, 22 Jun 2021 15:34:56 +0000
Message-ID: <127134.rc656341823@nixpkgs.nixlore.dev>
In-Reply-To: <127134.patch.1f6969dd5e57@nixpkgs.nixlore.dev>
References: <127134@nixpkgs.nixlore.dev> <127134.patch.1f6969dd5e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127134#discussion_r656341823
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.section.md b/nixos/doc/manual/release-notes/rl-2003.section.md
> @@ -0,0 +1,507 @@
> [...]
> +
> +  - If you use `postgresql` on a different server, you don\'t need to change anything as well since this module was never designed to configure remote databases.
> +
> +  - If you use `postgresql` and configured your synapse initially on `19.09` or older, you simply need to enable postgresql-support explicitly:
> +
> +    ```nix
> +    { ... }: {
> +      services.matrix-synapse = {

We're essentially throwing away information here! In `rl-2003.xml` there was a link to the options-list (IIRC `<xref linkend`), so one could introspect the option's documentation by clicking here, but this doesn't seem to be the case anymore.
