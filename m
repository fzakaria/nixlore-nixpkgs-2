From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] github-copilot-cli: init at 0.1.33
Date: Sun, 30 Apr 2023 02:28:30 +0000
Message-ID: <228854.rc1181153526@nixpkgs.nixlore.dev>
In-Reply-To: <228854.patch.b4cf1844130b@nixpkgs.nixlore.dev>
References: <228854@nixpkgs.nixlore.dev> <228854.patch.b4cf1844130b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228854#discussion_r1181153526
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/github-copilot-cli/default.nix b/pkgs/tools/misc/github-copilot-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "github-copilot-cli";
> +  version = "0.1.33";
> +
> +  src = fetchzip {
> +    url = "https://registry.npmjs.org/@githubnext/${pname}/-/${pname}-${version}.tgz";
> +    sha256 = "sha256-uTv6Z/AzvINinMiIfaaqRZDCmsAQ7tOE5SpuecpzGug=";

```suggestion
    hash = "sha256-uTv6Z/AzvINinMiIfaaqRZDCmsAQ7tOE5SpuecpzGug=";
```
SRI hash is appropriate.
