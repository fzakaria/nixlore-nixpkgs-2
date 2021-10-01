From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcat: init at unstable-2021-09-06
Date: Fri, 01 Oct 2021 23:00:31 +0000
Message-ID: <140202.rc720579767@nixpkgs.nixlore.dev>
In-Reply-To: <140202.patch.27c050932348@nixpkgs.nixlore.dev>
References: <140202@nixpkgs.nixlore.dev> <140202.patch.27c050932348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140202#discussion_r720579767
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/webcat/default.nix b/pkgs/tools/misc/webcat/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1apnra58mqrazbq53f0qlqnyyhjdvvdz995yridxva0fxmwpwcjy";
> +
> +  meta = with lib; {
> +    homepage = "https://rumpelsepp.org/blog/ssh-through-websocket/";
> +    description = "The lightweight swiss army knife for websockets";
> +    licence = lib.gpl3;

```suggestion
    licence = gpl3;
```
I believe you also have to specify `gpl3Only` or `gpl3Plus`, I think this program is `gpl3Plus`.
