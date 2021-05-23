From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 41.5.0.18815
Date: Sun, 23 May 2021 00:00:58 +0000
Message-ID: <122796.rc637464842@nixpkgs.nixlore.dev>
In-Reply-To: <122796.rc637464516@nixpkgs.nixlore.dev>
References: <122796@nixpkgs.nixlore.dev> <122796.rc637464516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122796#discussion_r637464842
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "webex";
> +  version = "41.5.0.18815";
> +
> +  src = fetchurl {
> +    # Official link: https://binaries.webex.com/WebexDesktop-Ubuntu-Official-Package/Webex.deb
> +    # New versions get uploaded to same link, so lock url for this version in archive.org
> +    url = "https://archive.org/download/webexhttpsbinaries.webex.comwebexdesktop-ubuntu-official-packagewebex.deb/Webex.deb";

Did I get the wrong link? I uploaded it to archive.org and this is the page I got the link from: https://archive.org/download/webexhttpsbinaries.webex.comwebexdesktop-ubuntu-official-packagewebex.deb
in that page I took the link for the "Webex.deb" file
