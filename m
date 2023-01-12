From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tidalapi: init at 0.7.0
Date: Thu, 12 Jan 2023 19:44:46 +0000
Message-ID: <210219.rc1068568404@nixpkgs.nixlore.dev>
In-Reply-To: <210219.patch.9f5fc1ba37ae@nixpkgs.nixlore.dev>
References: <210219@nixpkgs.nixlore.dev> <210219.patch.9f5fc1ba37ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210219#discussion_r1068568404
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    python-dateutil
> +  ];
> +
> +  doCheck = false;

Tidalapi has tests on the Github repository. So, you need to pull it from GitHub. And in case the tests cannot be applied because of the sandboxing, you need to specify why, in a comment, the tests are disabled.
