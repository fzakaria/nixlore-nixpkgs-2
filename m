From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ywsd: init at 0.13.1
Date: Fri, 15 Sep 2023 00:25:54 +0000
Message-ID: <255142.rc1326647943@nixpkgs.nixlore.dev>
In-Reply-To: <255142.patch.be498ef234bd@nixpkgs.nixlore.dev>
References: <255142@nixpkgs.nixlore.dev> <255142.patch.be498ef234bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255142#discussion_r1326647943
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ywsd/default.nix b/pkgs/development/python-modules/ywsd/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [
> +    "ywsd"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Yate routing engine for event telephone networks";
> +    homepage = "https://github.com/eventphone/ywsd";
> +    license = with licenses; [ agpl3 ];

```suggestion
    license = licenses.agpl3Plus;
```
https://github.com/eventphone/ywsd/blob/b5813beb8db1bbe112567e9c8afb7c8e2b13a871/setup.py#L26
