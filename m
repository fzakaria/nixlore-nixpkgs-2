From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tncattach: init at 0.1.9
Date: Wed, 14 Sep 2022 13:30:38 +0000
Message-ID: <191103.rc970811617@nixpkgs.nixlore.dev>
In-Reply-To: <191103.patch.7333590cb818@nixpkgs.nixlore.dev>
References: <191103@nixpkgs.nixlore.dev> <191103.patch.7333590cb818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191103#discussion_r970811617
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/tncattach/default.nix b/pkgs/applications/radio/tncattach/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "markqvist";
> +    repo = "tncattach";
> +    rev = "bb9ff10158c04a37cb3221152885a083e3059909";
> +    sha256 = "0n7ad4gqvpgabw2i67s51lfz386wmv0cvnhxq9ygxpsqmx9aynxk";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +

Fix cross-compilation:
```suggestion
  makeFlags = [ "compiler=$(CC)" ];

```
