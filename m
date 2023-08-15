From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.qbittorrent-api: init at 2023.7.52
Date: Tue, 15 Aug 2023 07:26:56 +0000
Message-ID: <249164.rc1294275374@nixpkgs.nixlore.dev>
In-Reply-To: <249164.patch.2e980b4e4319@nixpkgs.nixlore.dev>
References: <249164@nixpkgs.nixlore.dev> <249164.patch.2e980b4e4319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249164#discussion_r1294275374
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qbittorrent-api/default.nix b/pkgs/development/python-modules/qbittorrent-api/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pythonImportsCheck = [
> +    "qbittorrentapi"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python client implementation for qBittorrent's Web API";
> +    homepage = "https://github.com/rmartin16/qbittorrent-api";
> +    changelog = "https://github.com/rmartin16/qbittorrent-api/blob/main/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/rmartin16/qbittorrent-api/blob/v${version}/CHANGELOG.md";
```
