From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.qbittorrent-api: init at 2023.7.52
Date: Wed, 16 Aug 2023 05:53:06 +0000
Message-ID: <249164.rc1295408892@nixpkgs.nixlore.dev>
In-Reply-To: <249164.patch.2e980b4e4319@nixpkgs.nixlore.dev>
References: <249164@nixpkgs.nixlore.dev> <249164.patch.2e980b4e4319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249164#discussion_r1295408892
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qbittorrent-api/default.nix b/pkgs/development/python-modules/qbittorrent-api/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  propagatedBuildInputs = [
> +    requests
> +    six
> +    urllib3
> +    packaging
> +  ];
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
I think we don't need these inputs in run-time.
