From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.arteplussept: init at 1.1.1
Date: Tue, 11 Jan 2022 13:32:41 +0000
Message-ID: <154523.rc782145787@nixpkgs.nixlore.dev>
In-Reply-To: <154523.rc782126927@nixpkgs.nixlore.dev>
References: <154523@nixpkgs.nixlore.dev> <154523.rc782126927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154523#discussion_r782145787
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/xbmcswift2/default.nix b/pkgs/applications/video/kodi/addons/xbmcswift2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  passthru = {
> +    pythonPath = "lib";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/XBMC-Addons/script.module.xbmcswift2";
> +    description = "Framework to ease development of Kodi addons";
> +    license = licenses.gpl3;

Hm, it doesn't state anything. So I guess it is gpl3Only?
