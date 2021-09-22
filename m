From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliphist: init at 0.1.0
Date: Wed, 22 Sep 2021 15:28:34 +0000
Message-ID: <138752.rc714062016@nixpkgs.nixlore.dev>
In-Reply-To: <138752.patch.2e4ab91111f4@nixpkgs.nixlore.dev>
References: <138752@nixpkgs.nixlore.dev> <138752.patch.2e4ab91111f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138752#discussion_r714062016
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/cliphist/default.nix b/pkgs/tools/wayland/cliphist/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorSha256 = "sha256-UrKSDvskGwHjwkb/fjvaJZ8xXFD98BFeSJxwJpc8A+M=";
> +
> +  meta = with lib; {
> +    description = "Wayland clipboard manager";
> +    homepage = "https://github.com/sentriz/cliphist";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.dit7ya ];

```suggestion
    maintainers = with maintainers; [ dit7ya ];
```
