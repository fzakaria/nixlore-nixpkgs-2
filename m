From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Sun, 24 Apr 2022 00:29:16 +0000
Message-ID: <110962.rc857048330@nixpkgs.nixlore.dev>
In-Reply-To: <110962.rc857048275@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.rc857048275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r857048330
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

I tried to make the wrapProgram function work for both nb and bookmark with a for statement but that didn't work. Is there another way than just cloning it for bookmark?
