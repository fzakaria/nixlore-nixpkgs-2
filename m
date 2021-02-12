From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon,nixos/mastodon: init at 3.3.0
Date: Fri, 12 Feb 2021 13:41:39 +0000
Message-ID: <112898.rc575230244@nixpkgs.nixlore.dev>
In-Reply-To: <112898.patch.0640c215635b@nixpkgs.nixlore.dev>
References: <112898@nixpkgs.nixlore.dev> <112898.patch.0640c215635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112898#discussion_r575230244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.nix b/pkgs/servers/mastodon/update.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ yarn2nix bundix coreutils diffutils nix-prefetch-github gnused jq ];
> +
> +  meta = {
> +    maintainers = with stdenv.lib.maintainers; [ happy-river ];
> +    description = "Utility to generate Nix expressions for Mastodon's dependencies";
> +    platforms = stdenv.lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
