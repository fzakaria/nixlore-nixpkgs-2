From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.3.13 ->! 2.4.2
Date: Mon, 24 Aug 2020 02:12:18 +0000
Message-ID: <89198.rc475306912@nixpkgs.nixlore.dev>
In-Reply-To: <89198.patch.1237db4520be@nixpkgs.nixlore.dev>
References: <89198@nixpkgs.nixlore.dev> <89198.patch.1237db4520be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89198#discussion_r475306912
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/onedrive/default.nix b/pkgs/applications/networking/sync/onedrive/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>      description = "A complete tool to interact with OneDrive on Linux";
>      homepage = "https://github.com/abraunegg/onedrive";
>      license = licenses.gpl3;
> -    maintainers = with maintainers; [ srgom ianmjones ];
> +    maintainers = with maintainers; [];

Why remove the maintainers?
