From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Pantheon updates 2021-10-25, 2021-10-26
Date: Tue, 26 Oct 2021 06:22:03 +0000
Message-ID: <142810.rc736186980@nixpkgs.nixlore.dev>
In-Reply-To: <142810.rc736186596@nixpkgs.nixlore.dev>
References: <142810@nixpkgs.nixlore.dev> <142810.rc736186596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142810#discussion_r736186980
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/network/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/network/default.nix
> @@ -50,19 +50,6 @@ stdenv.mkDerivation rec {
>      wingpanel
>    ];
>  
> -  patches = [
> -    (substituteAll {
> -      src = ./fix-paths.patch;
> -      elementary_capnet_assist = elementary-capnet-assist;

We need to make sure the package is installed so that the indicator can find its desktop file.
