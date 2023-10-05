From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotherside: init at 0.9.0
Date: Thu, 05 Oct 2023 19:05:52 +0000
Message-ID: <193979.rc1347857328@nixpkgs.nixlore.dev>
In-Reply-To: <193979.patch.2c755a669cc7@nixpkgs.nixlore.dev>
References: <193979@nixpkgs.nixlore.dev> <193979.patch.2c755a669cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193979#discussion_r1347857328
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dotherside/default.nix b/pkgs/development/libraries/dotherside/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "dotherside";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "filcuc";
> +    repo = "DOtherside";

```suggestion
    repo = "dotherside";
```
