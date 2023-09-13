From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Wed, 13 Sep 2023 14:00:24 +0000
Message-ID: <254561.rc1324563830@nixpkgs.nixlore.dev>
In-Reply-To: <254561.patch.b79cb79b168d@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev> <254561.patch.b79cb79b168d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#discussion_r1324563830
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence2/default.nix b/pkgs/tools/networking/telepresence2/default.nix
> @@ -1,27 +1,51 @@
> [...]
> +    pname = "go-fuseftp";
> +    version = "0.4.2";
> +
> +    src = fetchFromGitHub {
> +      owner = "datawire";
> +      repo = "go-fuseftp";
> +      rev = "v${version}";
> +      sha256 = "sha256-bkaC+EOqFPQA4fDkVhO6EqgGhOJy31yGwVbbPoRd+70=";

```suggestion
      hash = "sha256-bkaC+EOqFPQA4fDkVhO6EqgGhOJy31yGwVbbPoRd+70=";
```
future proofing
