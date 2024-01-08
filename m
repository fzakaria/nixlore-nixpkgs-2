From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Mon, 08 Jan 2024 08:29:12 +0000
Message-ID: <247256.rc1444282456@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1444282456
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "xrdp sink/source pulseaudio modules";
> +    homepage = "https://github.com/neutrinolabs/pulseaudio-module-xrdp";
> +    license = licenses.lgpl21;
> +    maintainers = with maintainers; [ chvp lucasew ];

I'd rather not be a maintainer of the pulseaudio module. I don't use pulse, and don't necessarily need sound over xrdp myself.
