From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert rel notes to CommonMark
Date: Tue, 22 Jun 2021 16:01:41 +0000
Message-ID: <127134.rc656367015@nixpkgs.nixlore.dev>
In-Reply-To: <127134.rc656341823@nixpkgs.nixlore.dev>
References: <127134@nixpkgs.nixlore.dev> <127134.rc656341823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127134#discussion_r656367015
X-GitHub-Login: blaggacao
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

Yep, that's indeed not possible within Markdown :/ 


I guess we have to acknowledge: RFC72 is _not_ a pareto-improvement, but a trade-off one.
