From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kabeljau: init at 1.0.1
Date: Sat, 16 Apr 2022 17:26:52 +0000
Message-ID: <168930.rc851652495@nixpkgs.nixlore.dev>
In-Reply-To: <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev> <168930.patch.6fc05a99c87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930#discussion_r851652495
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${
> +      lib.makeBinPath [ bash dialog ]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Survive as a stray cat in an ncurses game";
> +    homepage = "https://codeberg.org/papojari/${pname}";

```suggestion
    homepage = "https://codeberg.org/papojari/kabeljau";
```

So it can be clicked
