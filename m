From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qv2ray: mark as broken on darwin
Date: Sat, 28 Jan 2023 05:46:31 +0000
Message-ID: <213081.rc1089650827@nixpkgs.nixlore.dev>
In-Reply-To: <213081.patch.57037b3ca5ac@nixpkgs.nixlore.dev>
References: <213081@nixpkgs.nixlore.dev> <213081.patch.57037b3ca5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213081#discussion_r1089650827
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
> @@ -74,9 +74,11 @@ mkDerivation rec {
>  
>    meta = with lib; {
>      description = "An GUI frontend to v2ray";
> -    homepage = "https://qv2ray.net";

The official website is no longer accessible. qv2ray has almost stopped maintaining
