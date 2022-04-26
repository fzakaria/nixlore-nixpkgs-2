From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Tue, 26 Apr 2022 20:41:07 +0000
Message-ID: <110962.rc859127319@nixpkgs.nixlore.dev>
In-Reply-To: <110962.rc857048275@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.rc857048275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r859127319
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      of features. `nb` is flexible.
> +    '';
> +    homepage = "https://xwmx.github.io/nb/";
> +    license = licenses.agpl3Plus;
> +    maintainers = [ maintainers.toonn ];
> +    platforms = platforms.all;
> +  };
> +}

I removed the optional deps.
