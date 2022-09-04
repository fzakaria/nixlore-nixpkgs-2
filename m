From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: 0.11.3 -> 0.12.0 and rework packaging
Date: Sun, 04 Sep 2022 10:02:49 +0000
Message-ID: <183261.rc962285792@nixpkgs.nixlore.dev>
In-Reply-To: <183261.patch.5fd39c263ef2@nixpkgs.nixlore.dev>
References: <183261@nixpkgs.nixlore.dev> <183261.patch.5fd39c263ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183261#discussion_r962285792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
> @@ -1,95 +1,73 @@
> [...]
> -  ]) ++ dbDrivers;
> +  ]);
>  
> -  # Tests are broken and throw the following for every test:
> -  #   TypeError: 'Mock' object is not subscriptable
> -  #
> -  # The tests were touched the last time in 2019 and upstream CI doesn't even build
> -  # those, so it's safe to assume that this part of the software is abandoned.

Does this comment still apply? If so I would like to at least add back that the tests are not functional/broken.
