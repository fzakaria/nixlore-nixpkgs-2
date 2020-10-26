From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixing some URLs
Date: Mon, 26 Oct 2020 01:21:56 +0000
Message-ID: <101569.rc511678949@nixpkgs.nixlore.dev>
In-Reply-To: <101569.patch.fefda2dd989b@nixpkgs.nixlore.dev>
References: <101569@nixpkgs.nixlore.dev> <101569.patch.fefda2dd989b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101569#discussion_r511678949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/bombono/default.nix b/pkgs/applications/video/bombono/default.nix
> @@ -1,20 +1,38 @@
> [...]
> +}:
> +
> +let
> +  fetchPatchFromAur = {name, sha256}:
> +    fetchpatch {
> +      inherit name sha256;
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/${name}?h=e6cc6bc80c672aaa1a2260abfe8823da299a192c";
> +      };

```suggestion
    };
```
