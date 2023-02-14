From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 14 Feb 2023 14:17:18 +0000
Message-ID: <216245.rc1105883293@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1105883293
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/linux-enable-ir-emitter/default.nix b/pkgs/applications/system/linux-enable-ir-emitter/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "EmixamPP";
> +    repo = pname;
> +    rev = "6f0a6f60ebe793a63cffd045057f464f9e4b6339";
> +    hash = "sha256-GqV+CQzdeb0eyDZA1yXJ0bu+p0yZYomD5Gq3nCJvwPk=";
> +  };
> +
> +  buildInputs = [ pythonInUse opencv pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ pythonInUse opencv ];
```
