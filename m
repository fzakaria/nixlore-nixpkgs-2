From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert rel notes to CommonMark
Date: Tue, 22 Jun 2021 15:48:01 +0000
Message-ID: <127134.rc656354371@nixpkgs.nixlore.dev>
In-Reply-To: <127134.rc656341823@nixpkgs.nixlore.dev>
References: <127134@nixpkgs.nixlore.dev> <127134.rc656341823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127134#discussion_r656354371
X-GitHub-Login: ryantm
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

I'm not sure there is a way around this because we cannot put a link in a fenced code block in CommonMark. Maybe we could do something like search for options with Javascript after the fact, or add them below fenced code blocks automatically?
