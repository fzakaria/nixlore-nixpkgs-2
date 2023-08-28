From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unstructured api init
Date: Mon, 28 Aug 2023 05:16:22 +0000
Message-ID: <251318.rc1306917239@nixpkgs.nixlore.dev>
In-Reply-To: <251318.patch.128321bca98a@nixpkgs.nixlore.dev>
References: <251318@nixpkgs.nixlore.dev> <251318.patch.128321bca98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251318#discussion_r1306917239
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unstructured-api/default.nix b/pkgs/servers/unstructured-api/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "unstructured-api";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Unstructured-IO";
> +    repo = "unstructured-api";
> +    rev = version;
> +    sha256 = "sha256-fk0YkGllggi0eWdp9ytHy4/9rChkcDnQvEvVAp1+RJw=";

```suggestion
    hash = "sha256-fk0YkGllggi0eWdp9ytHy4/9rChkcDnQvEvVAp1+RJw=";
```
