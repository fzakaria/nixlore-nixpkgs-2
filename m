From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flavours: 0.4.0 -> 0.5.0
Date: Wed, 30 Jun 2021 01:36:34 +0000
Message-ID: <128558.rc661068988@nixpkgs.nixlore.dev>
In-Reply-To: <128558.patch.e7b0b69a834b@nixpkgs.nixlore.dev>
References: <128558@nixpkgs.nixlore.dev> <128558.patch.e7b0b69a834b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128558#discussion_r661068988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flavours/default.nix b/pkgs/applications/misc/flavours/default.nix
> @@ -1,20 +1,29 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-rDy859jg+F8XC4sJogIgdn1FoT8cf7S+KORt+7kboAc=";
> +    sha256 = "1bgi6p7l0bh9k4vkwvngk7q19ynia0z1ninb1cq8qnwwpll6kbya";
>    };
>  
>    buildInputs = [ ]
>      ++ lib.optionals stdenv.isDarwin [ libiconv ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
```
