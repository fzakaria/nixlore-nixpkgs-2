From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvfancontrol: init at 0.5.1
Date: Mon, 31 May 2021 11:58:47 +0000
Message-ID: <125070.rc642434705@nixpkgs.nixlore.dev>
In-Reply-To: <125070.patch.aee5fce4265e@nixpkgs.nixlore.dev>
References: <125070@nixpkgs.nixlore.dev> <125070.patch.aee5fce4265e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125070#discussion_r642434705
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvfancontrol/default.nix b/pkgs/tools/misc/nvfancontrol/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +
> +  meta = with lib; {
> +    description = "NVidia dynamic fan control for Linux";
> +    homepage = "https://github.com/foucault/nvfancontrol";
> +    changelog = "https://github.com/foucault/nvfancontrol/releases/tag/${version}";
> +    license = with licenses; [ gpl3Only ];
> +    maintainers = with maintainers; [ devins2518 ];

```suggestion
    platforms = platforms.linux;
    maintainers = with maintainers; [ devins2518 ];
```
