From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins.freemarker: init at 1.5.305
Date: Wed, 17 Feb 2021 15:57:59 +0000
Message-ID: <113410.rc577732042@nixpkgs.nixlore.dev>
In-Reply-To: <113410.patch.542d538dc765@nixpkgs.nixlore.dev>
References: <113410@nixpkgs.nixlore.dev> <113410.patch.542d538dc765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113410#discussion_r577732042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -413,6 +413,22 @@ rec {
> [...]
> +      url = "https://github.com/ddekany/jbosstools-freemarker/releases/download/v${version}/freemarker.site-${version}.zip";
> +      sha256 = "1qrhi300vk07gi14r445wvy0bvghbjd6c4k7q09pqpaxv6raiczn";
> +      stripRoot = false;
> +    };
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/ddekany/jbosstools-freemarker";
> +      description = "Plugin that provides an editor for Apache FreeMarker .ftl (and .ftlh, .ftlx, etc.) files with syntax error markers as you type, syntax highlighting (for the template language only), and some code completion.";

that is to long for description.
