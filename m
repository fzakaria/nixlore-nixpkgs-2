From: "hmajid2301" <hmajid2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charasay: init at 2.0.0
Date: Wed, 10 Jul 2024 19:05:44 +0000
Message-ID: <234029.rc1672807847@nixpkgs.nixlore.dev>
In-Reply-To: <234029.rc1671374941@nixpkgs.nixlore.dev>
References: <234029@nixpkgs.nixlore.dev> <234029.rc1671374941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234029#discussion_r1672807847
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/charasay/default.nix b/pkgs/tools/misc/charasay/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postPatch = ''
> +    rm .cargo/config.toml
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --cmd himalaya \

bad copy post I think :see_no_evil:
