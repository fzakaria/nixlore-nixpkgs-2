From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remontoire: init at 20220619
Date: Mon, 14 Aug 2023 15:30:33 +0000
Message-ID: <249141.rc1293634822@nixpkgs.nixlore.dev>
In-Reply-To: <249141.patch.3ad76575c14a@nixpkgs.nixlore.dev>
References: <249141@nixpkgs.nixlore.dev> <249141.patch.3ad76575c14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249141#discussion_r1293634822
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remontoire/default.nix b/pkgs/applications/misc/remontoire/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "remontoire";
> +  version = "20220619";
> +
> +  src = fetchFromGitHub {
> +    owner = "regolith-linux";
> +    repo = pname;
> +    rev = "68d562c78d6e0094ca744bd7161c308f583e93e";
> +    sha256 = "Cb6tzTGZdQA9oA04DO/xLBw5F+FRj5BM2Aa62YWGmZA=";

```suggestion
    hash = "sha256-Cb6tzTGZdQA9oA04DO/xLBw5F+FRj5BM2Aa62YWGmZA=";
```
