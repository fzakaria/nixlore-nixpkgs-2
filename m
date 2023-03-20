From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux-sessionizer: init at 0.2.0
Date: Mon, 20 Mar 2023 00:53:55 +0000
Message-ID: <221798.rc1141522433@nixpkgs.nixlore.dev>
In-Reply-To: <221798.patch.d80259980587@nixpkgs.nixlore.dev>
References: <221798@nixpkgs.nixlore.dev> <221798.patch.d80259980587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221798#discussion_r1141522433
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "The fastest way to manage projects as tmux sessions";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vinnymeller ];
> +    };

```suggestion
  };
```
