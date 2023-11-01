From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spip: init at unstable-2023-04-19
Date: Wed, 01 Nov 2023 12:53:29 +0000
Message-ID: <247476.rc1378762443@nixpkgs.nixlore.dev>
In-Reply-To: <247476.r1708074653@nixpkgs.nixlore.dev>
References: <247476@nixpkgs.nixlore.dev> <247476.r1708074653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247476#discussion_r1378762443
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spip/default.nix b/pkgs/applications/science/biology/spip/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A random forest model for splice prediction in genomics";
> +    license     = licenses.mit;
> +    homepage    = "https://github.com/raphaelleman/SPiP";
> +    maintainers = with maintainers; [ apraga ];
> +    platforms = platforms.unix;
> +  };

```suggestion
    mainProgram = "spip";
  };
```
