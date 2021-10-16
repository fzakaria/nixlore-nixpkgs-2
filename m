From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: init at 15.5.4
Date: Sat, 16 Oct 2021 18:56:52 +0000
Message-ID: <141815.rc730299952@nixpkgs.nixlore.dev>
In-Reply-To: <141815.patch.9889c07eb3c6@nixpkgs.nixlore.dev>
References: <141815@nixpkgs.nixlore.dev> <141815.patch.9889c07eb3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141815#discussion_r730299952
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      a Teeworlds modification with a unique cooperative gameplay.
> +      Help each other play through custom maps with up to 64 players,
> +      compete against the best in international tournaments,
> +      design your own maps, or run your own server.
> +    '';
> +    homepage = "https://ddnet.tw";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ sirseruju legendofmiracles ];

```suggestion
    maintainers = with maintainers; [ sirseruju legendofmiracles ];
    mainProgram = "DDNet";
```
