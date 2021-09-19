From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.zncplayback: init at 0.2.1
Date: Sun, 19 Sep 2021 21:57:51 +0000
Message-ID: <138568.rc711809107@nixpkgs.nixlore.dev>
In-Reply-To: <138568.patch.83e9b0217f12@nixpkgs.nixlore.dev>
References: <138568@nixpkgs.nixlore.dev> <138568.patch.83e9b0217f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138568#discussion_r711809107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix b/pkgs/applications/networking/irc/weechat/scripts/zncplayback/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/weechat/scripts/raw/bcc9643136addd2cd68ac957dd64e336e4f88aa1/python/zncplayback.py";
> +    sha256 = "1k32p6naxg40g664ip48zvm61xza7l9az3v3rawmjw97i0mwz7y3";
> +  };
> +
> +  unpackPhase = ''
> +    :
> +  '';

Please use dontUnpack instead.
