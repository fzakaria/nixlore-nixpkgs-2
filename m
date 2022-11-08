From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itd: init at 0.0.9
Date: Tue, 08 Nov 2022 17:41:15 +0000
Message-ID: <200093.rc1016938610@nixpkgs.nixlore.dev>
In-Reply-To: <200093.patch.3997f3c3e5aa@nixpkgs.nixlore.dev>
References: <200093@nixpkgs.nixlore.dev> <200093.patch.3997f3c3e5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200093#discussion_r1016938610
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/itd/default.nix b/pkgs/applications/misc/itd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "itd is a daemon to interact with the PineTime running InfiniTime";
> +    homepage = "https://gitea.arsenm.dev/Arsen6331/itd";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ mindavi ];
> +  };

```suggestion
    platforms = platforms.linux;
  };
```
Matches what's said in the [README](https://gitea.arsenm.dev/Arsen6331/itd#cross-compiling)
