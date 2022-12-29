From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: init at 2.0.3-543
Date: Thu, 29 Dec 2022 07:00:29 +0000
Message-ID: <208086.rc1058772708@nixpkgs.nixlore.dev>
In-Reply-To: <208086.rc1058771094@nixpkgs.nixlore.dev>
References: <208086@nixpkgs.nixlore.dev> <208086.rc1058771094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208086#discussion_r1058772708
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  unpackCmd = "mkdir root; ${dpkg}/bin/dpkg-deb -x $curSrc root";
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    wrapGAppsHook
> +    copyDesktopItems
> +  ];

Done. Thanks for the suggestion
