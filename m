From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyCA: 2.1 -> 4.5
Date: Wed, 10 May 2023 06:28:11 +0000
Message-ID: <230821.rc1189412921@nixpkgs.nixlore.dev>
In-Reply-To: <230821.rc1189412077@nixpkgs.nixlore.dev>
References: <230821@nixpkgs.nixlore.dev> <230821.rc1189412077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230821#discussion_r1189412921
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pyca/default.nix b/pkgs/applications/video/pyca/default.nix
> @@ -1,25 +1,70 @@
> [...]
> +      sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
> +    };
> +
> +    npmDepsHash = "sha256-0U+semrNWTkNu3uQQkiJKZT1hB0/IfkL84G7/oP8XYY=";
> +
> +    nativeBuildInputs = [ python ];
> +
> +    patches = [ ./add-package-json-version.patch ];

It's also possible to use `jq` and it's setpath function
