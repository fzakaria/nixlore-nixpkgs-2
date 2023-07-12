From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: init at 4.2.6
Date: Wed, 12 Jul 2023 00:39:23 +0000
Message-ID: <210565.rc1260427101@nixpkgs.nixlore.dev>
In-Reply-To: <210565.patch.eb182be87243@nixpkgs.nixlore.dev>
References: <210565@nixpkgs.nixlore.dev> <210565.patch.eb182be87243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210565#discussion_r1260427101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/poetry-git-overlay.nix b/pkgs/servers/irrd/poetry-git-overlay.nix
> @@ -0,0 +1,14 @@
> +{ pkgs }:
> +self: super: {
> +
> +  irrd = super.irrd.overridePythonAttrs (
> +    _: {
> +      src = pkgs.fetchgit {
> +        url = "https://github.com/irrdnet/irrd.git";
> +        rev = "1f6cefbfc70802c67f4a8911c3f0bf2c1cf7e18a";

Upstream is tagging releases so this should be a tag
