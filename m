From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: update locale path patch
Date: Tue, 16 Aug 2022 13:02:21 +0000
Message-ID: <186521.rc946750086@nixpkgs.nixlore.dev>
In-Reply-To: <186521.patch.b9b7c80f7a76@nixpkgs.nixlore.dev>
References: <186521@nixpkgs.nixlore.dev> <186521.patch.b9b7c80f7a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186521#discussion_r946750086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
> @@ -41,11 +41,6 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      patchShebangs .

Can we update to be specific?
