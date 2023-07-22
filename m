From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 22 Jul 2023 11:42:54 +0000
Message-ID: <244326.rc1271285991@nixpkgs.nixlore.dev>
In-Reply-To: <244326.r1542085469@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.r1542085469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1271285991
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/gtk-docs.nix b/pkgs/applications/misc/rtfm/gtk-docs.nix
> @@ -0,0 +1,77 @@
> [...]
> +    hash = "sha256-YobWcLJm8owjrz6c6aPMCrVZqYDvNpjIt5Zea2CtAZY=";
> +  };
> +
> +  pango_ver = "1.50.14";
> +  pango_docs = fetchFromGitHub {
> +    owner = "GNOME";
> +    repo = "pango";
> +    rev = "refs/tags/${finalAttrs.pango_ver}";

```suggestion
    rev = "refs/tags/${finalAttrs.pango_version}";
```
