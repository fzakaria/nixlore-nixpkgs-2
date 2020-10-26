From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.wingpanel-indicator-bluetooth: 2.1.5 -> 2020-10-01
Date: Mon, 26 Oct 2020 18:26:18 +0000
Message-ID: <101785.rc512178278@nixpkgs.nixlore.dev>
In-Reply-To: <101785.patch.a05f7f73a55f@nixpkgs.nixlore.dev>
References: <101785@nixpkgs.nixlore.dev> <101785.patch.a05f7f73a55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101785#discussion_r512178278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/bluetooth/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/bluetooth/default.nix
> @@ -18,13 +18,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-txEjChutJCse/WjgQEfo+MSeeGWdpHUABGCsAqK6i3o=";
> +    rev = "95c05e6c44404ff13e506fe487ffab177d422bcf";
> +    sha256 = "sha256-txEjChutJCse/WjgQEfo+MSeeGWdpHUABGCsAqK7i3o=";

The sha256 should change right?
