From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-af-readability: init at unstable-2025-10-16
Date: Wed, 13 Dec 2023 08:43:24 +0000
Message-ID: <257927.rc1425025740@nixpkgs.nixlore.dev>
In-Reply-To: <257927@nixpkgs.nixlore.dev>
References: <257927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257927#discussion_r1425025740
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/plugin-readability/default.nix b/pkgs/servers/tt-rss/plugin-readability/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "unstable-2023-04-02";
> +
> +  src = fetchgit {
> +    url    = "https://git.tt-rss.org/fox/ttrss-af-readability.git";
> +    sha256 = "sha256-Pbwp+s4G+mOwjseiejb0gbHpInc2lvR+sv85sRP/DVg=";
> +    rev = "cdc97d886cb7085f9c44a1796ee4bbbf57534d06";
> +  };
> +

```suggestion

  dontBuild = true;

```
