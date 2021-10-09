From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cozy-drive: Add Cozy Drive package.
Date: Sat, 09 Oct 2021 13:48:24 +0000
Message-ID: <138730.rc725489952@nixpkgs.nixlore.dev>
In-Reply-To: <138730.patch.f250d7808294@nixpkgs.nixlore.dev>
References: <138730@nixpkgs.nixlore.dev> <138730.patch.f250d7808294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138730#discussion_r725489952
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cozy-drive/default.nix b/pkgs/applications/networking/cozy-drive/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Cozy Drive is a synchronization tool for your files and folders with Cozy Cloud.";
> +    homepage = "https://cozy.io";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ "Simarra" ];

The wrong maintainer format here is causing the nixos-search import to [fail](https://github.com/NixOS/nixos-search/runs/3846627702?check_suite_focus=true#step:8:13)
