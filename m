From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3altlayout: init at 0.3
Date: Fri, 20 Nov 2020 20:16:47 +0000
Message-ID: <104321.rc527948045@nixpkgs.nixlore.dev>
In-Reply-To: <104321.patch.36118d4a9dea@nixpkgs.nixlore.dev>
References: <104321@nixpkgs.nixlore.dev> <104321.patch.36118d4a9dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104321#discussion_r527948045
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/altlayout.nix b/pkgs/applications/window-managers/i3/altlayout.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  nativeBuildInputs =  with python3Packages; [ enum-compat i3ipc docopt ];
> +  pythonPath = with python3Packages; [ enum-compat i3ipc docopt ];
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ magnetophon ];
> +    description = "helps you handle more efficiently your screen real estate in i3wm by auto-splitting windows on their longest side.";

```suggestion
    description = "Helps you handle more efficiently your screen real estate in i3wm by auto-splitting windows on their longest side";
```

See https://nixos.org/manual/nixpkgs/unstable/#sec-standard-meta-attributes
