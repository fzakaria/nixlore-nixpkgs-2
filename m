From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamback: init at 0.3.6
Date: Thu, 22 Jun 2023 11:05:33 +0000
Message-ID: <231659.rc1238373377@nixpkgs.nixlore.dev>
In-Reply-To: <231659.patch.906c716d22a1@nixpkgs.nixlore.dev>
References: <231659@nixpkgs.nixlore.dev> <231659.patch.906c716d22a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231659#discussion_r1238373377
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "async-tkinter-loop"
> +    "platformdirs"
> +    "Pillow"
> +  ];
> +
> +  makeWrapperArgs = [
> +    ''--prefix TK_LIBRARY : "${pkgs.tk}/lib/tk8.6"''
> +  ];

```suggestion
```

Fixed two weeks ago.
