From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.8.2 -> 0.9.0
Date: Tue, 26 Jul 2022 12:51:50 +0000
Message-ID: <182947.rc929925595@nixpkgs.nixlore.dev>
In-Reply-To: <182947.rc929923277@nixpkgs.nixlore.dev>
References: <182947@nixpkgs.nixlore.dev> <182947.rc929923277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182947#discussion_r929925595
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
> @@ -5,23 +5,24 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-7T3VmcI9CWrKROQ0U2du2d8e0A6XnOxpd8Zl0T4w+KQ=";
> +    sha256 = "sha256-iazp3Qx2AivuL+S1Ma/64BLJtE46tc33dq5qsgw+a6Q=";
>    };
>  
> -  cargoSha256 = "sha256-WuoN7b9Fw2Op8tck4ek8gyufInlbPkDHHtLAsbG1NLE=";
> +  cargoSha256 = "sha256-FBW3Hl67Efnc/sNGM1LQw6msWHCYRj3KwfmSD2lpbUc=";

This feels like it should happen automatically. I'm as confused as people in https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1060113970
