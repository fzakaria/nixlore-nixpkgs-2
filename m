From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] session-desktop-appimage: init at 1.7.1
Date: Sun, 29 Aug 2021 03:13:13 +0000
Message-ID: <135831.rc697948111@nixpkgs.nixlore.dev>
In-Reply-To: <135831.patch.132593e33437@nixpkgs.nixlore.dev>
References: <135831@nixpkgs.nixlore.dev> <135831.patch.132593e33437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135831#discussion_r697948111
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    url = "https://github.com/oxen-io/session-desktop/releases/download/v${version}/session-desktop-linux-x86_64-${version}.AppImage";
> +    sha256 = "08vnkxj2w2k7lhygs5qhbyikpvw5nmby3qhxigbbkj5qj1wvs48b";
> +  };
> +
> +  meta = with lib; {
> +    description = "Onion routing based messenger";
> +    homepage = "https://getsession.org/";
> +    license = licenses.gpl3;

specify `gpl3Only` or `gpl3Plus`
