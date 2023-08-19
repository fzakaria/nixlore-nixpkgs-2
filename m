From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-kde: init at unstable-2023-08-15
Date: Sat, 19 Aug 2023 17:49:47 +0000
Message-ID: <247601.rc1299234786@nixpkgs.nixlore.dev>
In-Reply-To: <247601.patch.db58732cbe66@nixpkgs.nixlore.dev>
References: <247601@nixpkgs.nixlore.dev> <247601.patch.db58732cbe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247601#discussion_r1299234786
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/whitesur-kde/default.nix b/pkgs/data/themes/whitesur-kde/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "whitesur-kde";
> +  version = "unstable-2023-07-16";
> +
> +  src = fetchFromGitHub {
> +    owner = "vinceliuice";
> +    repo = pname;

```suggestion
    repo = finalAttrs.pname;
```
