From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/typesense: init at 0.24.1
Date: Sat, 22 Jul 2023 13:56:53 +0000
Message-ID: <244233.rc1271299349@nixpkgs.nixlore.dev>
In-Reply-To: <244233.patch.234dd85da0ff@nixpkgs.nixlore.dev>
References: <244233@nixpkgs.nixlore.dev> <244233.patch.234dd85da0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244233#discussion_r1271299349
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/typesense/default.nix b/pkgs/servers/search/typesense/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    inherit hash;
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  sourceRoot = ".";

Why is it needed?
