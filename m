From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mozwire: init at 0.4.1
Date: Wed, 19 Aug 2020 03:39:03 +0000
Message-ID: <95754.rc472646912@nixpkgs.nixlore.dev>
In-Reply-To: <95754.patch.2e3621ae1bbc@nixpkgs.nixlore.dev>
References: <95754@nixpkgs.nixlore.dev> <95754.patch.2e3621ae1bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95754#discussion_r472646912
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mozwire/default.nix b/pkgs/tools/networking/mozwire/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "NilsIrl";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1slfb6m22vzglnrxahlhdcwzwpf3b817mskdx628s92mjzngzyih";
> +  };
> +
> +  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.Security ];

```suggestion
  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security ];
```
