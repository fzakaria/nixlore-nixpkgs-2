From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Fri, 18 Aug 2023 17:43:28 +0000
Message-ID: <231366.rc1298704790@nixpkgs.nixlore.dev>
In-Reply-To: <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1298704790
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    '';
> +  };
> +
> +  meta = {
> +    homepage = "https://shaka-project.github.io/shaka-packager/html/";
> +    description = "Media packaging framework for VOD and Live DASH and HLS applications";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ ];

```suggestion
    mainProgram = "packager";
    maintainers = with lib.maintainers; [ ];
```

Sorry, I forgot this.
