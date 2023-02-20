From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-meta: init at 1.14.2
Date: Mon, 20 Feb 2023 15:12:12 +0000
Message-ID: <191365.rc1112071563@nixpkgs.nixlore.dev>
In-Reply-To: <191365.rc1112051610@nixpkgs.nixlore.dev>
References: <191365@nixpkgs.nixlore.dev> <191365.rc1112051610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191365#discussion_r1112071563
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/clash-meta/default.nix b/pkgs/tools/networking/clash-meta/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-3j+5fF57eu7JJd3rnrWYwuWDivycUkUTTzptYaK3G/Q=";
> +
> +  # Do not build testing suit
> +  excludedPackages = [ "./test" ];
> +
> +  CGO_ENABLED = 0;

> Why disabling CGO.

Referring to https://github.com/NixOS/nixpkgs/blob/92247c104e4363e6dbb2ebb794cbfd7165b3031d/pkgs/tools/networking/clash/default.nix#L19
It could also successfully build with CGO enabled.
