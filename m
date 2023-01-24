From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-livesplit-one: init at 0.2.0
Date: Tue, 24 Jan 2023 18:22:49 +0000
Message-ID: <212262.rc1085721853@nixpkgs.nixlore.dev>
In-Reply-To: <212262.patch.46ca0b4c43c1@nixpkgs.nixlore.dev>
References: <212262@nixpkgs.nixlore.dev> <212262.patch.46ca0b4c43c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212262#discussion_r1085721853
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "OBS Studio plugin for adding LiveSplit One as a source";
> +    homepage = "https://github.com/CryZe/obs-livesplit-one";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = [ maintainers.Bauke ];
> +  };

```suggestion
    platforms = obs-studio.meta.platforms;
  };
```

This should hopefully fix the [CI error](https://gist.github.com/GrahamcOfBorg/0a929b67c988e37bfe01f1c5144dce97)
