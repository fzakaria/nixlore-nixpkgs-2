From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapeshifter-dispatcher: init at 3.0.1
Date: Wed, 14 Sep 2022 06:13:07 +0000
Message-ID: <190981.rc970354646@nixpkgs.nixlore.dev>
In-Reply-To: <190981.patch.24ffbcb3f6ed@nixpkgs.nixlore.dev>
References: <190981@nixpkgs.nixlore.dev> <190981.patch.24ffbcb3f6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190981#discussion_r970354646
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shapeshifter-dispatcher/default.nix b/pkgs/tools/networking/shapeshifter-dispatcher/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description =
> +      "The Shapeshifter project provides network protocol shapeshifting technology (also sometimes referred to as obfuscation).";
> +    homepage = "https://github.com/OperatorFoundation/shapeshifter-dispatcher";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kurnevsky ];
> +    platforms = platforms.all;

```suggestion
```
`buildGoModule` sets default `meta.platforms`.
