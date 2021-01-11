From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdr-plus: init at 2020-10-29
Date: Mon, 11 Jan 2021 18:19:10 +0000
Message-ID: <102922.rc555248335@nixpkgs.nixlore.dev>
In-Reply-To: <102922.patch.9d95646336ca@nixpkgs.nixlore.dev>
References: <102922@nixpkgs.nixlore.dev> <102922.patch.9d95646336ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102922#discussion_r555248335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdr-plus/default.nix b/pkgs/applications/graphics/hdr-plus/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "hdr-plus";
> +    rev = "132bd73ccd4eaef9830124605c93f06a98607cfa";
> +    sha256 = "1n49ggrppf336p7n510kapzh376791bysxj3f33m3bdzksq360ps";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/timothybrooks/hdr-plus/commit/077e1a476279539c72e615210762dca27984c57b.patch";

Please comment why this is required.
