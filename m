From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.skorch: 0.14.0 -> 0.15.0
Date: Tue, 19 Sep 2023 12:22:37 +0000
Message-ID: <255709.rc1330040157@nixpkgs.nixlore.dev>
In-Reply-To: <255709.patch.9ea632eadd87@nixpkgs.nixlore.dev>
References: <255709@nixpkgs.nixlore.dev> <255709.patch.9ea632eadd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255709#discussion_r1330040157
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -2,28 +2,46 @@
> [...]
> +    torch
> +    tqdm
> +  ];
> +
> +  nativeCheckInputs = [
> +    flaky
> +    pandas
> +    pytestCheckHook

Does it work if you move this to `nativeCheckInputs`
