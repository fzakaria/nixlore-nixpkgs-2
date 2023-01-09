From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 09 Jan 2023 05:47:45 +0000
Message-ID: <209770.rc1064299193@nixpkgs.nixlore.dev>
In-Reply-To: <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1064299193
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  # litemdview -v
> +  version = "0.0.32";
> +
> +  src = fetchFromGitea {
> +    domain = "notabug.org";
> +    owner = "g0tsu";
> +    repo = "litemdview";
> +    rev = "eacbbc837e";

That is not the proper `rev` for the mentioned version.

```suggestion
    rev = "litemdview-0.0.32";
```

or

```suggestion
    rev = "a8ba9977bc339f71f7ffef656b40ebfd12d4e6c3";
```

Preferably the former though, as using the tag is easier to verify by humans.

Please remember to also update the `hash` then.
