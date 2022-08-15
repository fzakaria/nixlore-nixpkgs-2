From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Mon, 15 Aug 2022 15:20:50 +0000
Message-ID: <185858.rc945866786@nixpkgs.nixlore.dev>
In-Reply-To: <185858.rc943818660@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.rc943818660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r945866786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    patchelf \
> +      --add-needed libwnck-3.so \
> +      --add-needed libpipewire-0.3.so \
> +      --add-needed libpulse.so \
> +      "$out/bin/soundux"

> GitHub's UI is not making it clear which lines you are commenting on here

Those lines:

![image](https://user-images.githubusercontent.com/7258858/184663801-a5a9fff4-15c1-40b8-91bb-20060cd11a33.png)
