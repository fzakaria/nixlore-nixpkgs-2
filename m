From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unused bindings
Date: Thu, 09 Dec 2021 18:38:56 +0000
Message-ID: <149892.rc766057112@nixpkgs.nixlore.dev>
In-Reply-To: <149892.r828059891@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev> <149892.r828059891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892#discussion_r766057112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
> @@ -4,13 +4,6 @@ let
>    buildNumber = "12682";
>    version = "3.0.2";
>    baseUrl = "https://global.download.synology.com/download/Utility/SynologyDriveClient";
> -  meta = with lib; {

Often, it reveals forgotten use. So rather than delete we need to add.
