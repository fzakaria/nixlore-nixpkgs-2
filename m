From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiodiscover: init at 1.3.2
Date: Wed, 31 Mar 2021 23:55:04 +0000
Message-ID: <118176.rc605292455@nixpkgs.nixlore.dev>
In-Reply-To: <118176.patch.eca0abfd504e@nixpkgs.nixlore.dev>
References: <118176@nixpkgs.nixlore.dev> <118176.patch.eca0abfd504e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118176#discussion_r605292455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiodiscover/default.nix b/pkgs/development/python-modules/aiodiscover/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      name = "remove-entry_point.patch";
> +      url = "https://github.com/bdraco/aiodiscover/pull/9/commits/4c497fb7d4c8685a78209c710e92e0bd17f46bb2.patch";
> +      sha256 = "0py9alhg6qdncbn6a04mrnjhs4j19kg759dv69knpqzryikcfa63";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    pytest-runner

Can we patch that out?
