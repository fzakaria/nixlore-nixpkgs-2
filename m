From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Mon, 17 Apr 2023 20:00:51 +0000
Message-ID: <199379.rc1169213804@nixpkgs.nixlore.dev>
In-Reply-To: <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1169213804
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pipewire
> +    pipewire.pulse
> +    xdg-desktop-portal
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/maltejur/discord-screenaudio";
> +    description = "A custom discord client that supports streaming with audio on Linux.";

```suggestion
    description = "A custom discord client that supports streaming with audio on Linux";
```
