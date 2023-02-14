From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdisplay-info: init at 0.1.0
Date: Tue, 14 Feb 2023 15:30:50 +0000
Message-ID: <216315.rc1105984863@nixpkgs.nixlore.dev>
In-Reply-To: <216315.rc1105924798@nixpkgs.nixlore.dev>
References: <216315@nixpkgs.nixlore.dev> <216315.rc1105924798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216315#discussion_r1105984863
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdisplay-info/default.nix b/pkgs/development/libraries/libdisplay-info/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-jfi7RpEtyQicW0WWhrQg28Fta60YWxTbpbmPHmXxDhw=";
> +  };
> +
> +  nativeBuildInputs = [ meson pkg-config ninja edid-decode python3 ];
> +
> +  buildInputs = [ hwdata ];
> +
> +  prePatch = ''

I don't believe this case specifically blocks code readability. So I will not be against.
