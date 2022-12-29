From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: init at 2.0.3-543
Date: Thu, 29 Dec 2022 07:12:06 +0000
Message-ID: <208086.rc1058776485@nixpkgs.nixlore.dev>
In-Reply-To: <208086.patch.354f6e9b7c4d@nixpkgs.nixlore.dev>
References: <208086@nixpkgs.nixlore.dev> <208086.patch.354f6e9b7c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208086#discussion_r1058776485
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      name = "qq";
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://im.qq.com/linuxqq/";
> +    description = "Messaging app";
> +    platforms = [ "x86_64-linux" ];

Oops. Also this.

```suggestion
    platforms = [ "x86_64-linux" "aarch64-linux" ];
```
