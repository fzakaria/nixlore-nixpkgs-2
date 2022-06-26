From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Sun, 26 Jun 2022 12:57:41 +0000
Message-ID: <179112.rc906811287@nixpkgs.nixlore.dev>
In-Reply-To: <179112.rc906803600@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev> <179112.rc906803600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#discussion_r906811287
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Wasn't aware of these, thanks!
