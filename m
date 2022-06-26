From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Sun, 26 Jun 2022 21:49:06 +0000
Message-ID: <176812.rc906874760@nixpkgs.nixlore.dev>
In-Reply-To: <176812.rc905924743@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.rc905924743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r906874760
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "github.com/mgechev/revive/cli.version=${version}"
> +    "-X"
> +    "github.com/mgechev/revive/cli.date=2022-06-22"
> +    "-X"
> +    "github.com/mgechev/revive/cli.commit=23828cc39d4f91b69247bdea0ab4903bd6c1912e"
> +    "-X"
> +    "github.com/mgechev/revive/cli.builtBy=nixpkgs"
> +  ];

I very much appreciate the detailed response, thank you ❤️ ! I will fix this :)
