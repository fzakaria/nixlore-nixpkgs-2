From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 01 Jan 2021 05:35:28 +0000
Message-ID: <108063.rc550733836@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc550731727@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc550731727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r550733836
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/minimal-manual.nix b/doc/minimal-manual.nix
> @@ -0,0 +1,95 @@
> [...]
> +with pkgs;
> +
> +let
> +
> +  rootPath = "http://localhost:8000/result";
> +
> +  rewriteHeader = ''s|# ([^{]*)\s\{(#([^}]*))}$|# [\1](\2)|g'';
> +  rewriteAdmonitionStart = ''s|::: warning|<h3 class="title">Warning</h3>\n|g'';

added support for all the admonition types.
