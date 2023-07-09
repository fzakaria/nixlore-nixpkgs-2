From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semaphore-bot: init at 0.16.0
Date: Sun, 09 Jul 2023 01:10:51 +0000
Message-ID: <242335.rc1257393567@nixpkgs.nixlore.dev>
In-Reply-To: <242335@nixpkgs.nixlore.dev>
References: <242335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242335#discussion_r1257393567
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semaphore/default.nix b/pkgs/development/python-modules/semaphore/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "semaphore" ];
> +
> +  meta = with lib; {
> +    description = "Simple rule-based bot library for Signal Private Messenger";
> +    homepage = "https://github.com/lwesterhof/semaphore";
> +    license = with licenses; [ agpl3 ];

```suggestion
    license = with licenses; [ agpl3Plus ];
```
https://github.com/lwesterhof/semaphore/blob/b1914a60e3cbfbf682b1fa61e91b51f144e83192/semaphore/__init__.py#L6-L9
