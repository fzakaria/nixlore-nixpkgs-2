From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remontoire: init at 20220619
Date: Mon, 14 Aug 2023 15:29:47 +0000
Message-ID: <249141.rc1293633062@nixpkgs.nixlore.dev>
In-Reply-To: <249141.patch.3ad76575c14a@nixpkgs.nixlore.dev>
References: <249141@nixpkgs.nixlore.dev> <249141.patch.3ad76575c14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249141#discussion_r1293633062
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remontoire/default.nix b/pkgs/applications/misc/remontoire/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "remontoire";
> +  version = "20220619";
> +
> +  src = fetchFromGitHub {
> +    owner = "regolith-linux";
> +    repo = pname;

```suggestion
    repo = "remontoire";
```
