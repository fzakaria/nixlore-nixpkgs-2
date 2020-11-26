From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vscode-extensions.b4dm4n.nixpkgs-fmt init at 0.0.1
Date: Thu, 26 Nov 2020 22:18:53 +0000
Message-ID: <95227.rc531239750@nixpkgs.nixlore.dev>
In-Reply-To: <95227@nixpkgs.nixlore.dev>
References: <95227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95227#discussion_r531239750
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nixpkgs-fmt/default.nix b/pkgs/misc/vscode-extensions/nixpkgs-fmt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    publisher = "B4dM4n";
> +    version = "0.0.1";
> +    sha256 = "bf3da4537e81d7190b722d90c0ba65fd204485f49696d203275afb4a8ac772bf";
> +  };
> +
> +  nativeBuildInputs = [
> +    jq
> +  ];

is this just needed at build time? It won't be available when the extension is running
