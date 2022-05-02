From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BCHD: init at 0.18.1
Date: Mon, 02 May 2022 20:11:20 +0000
Message-ID: <171026.rc863154971@nixpkgs.nixlore.dev>
In-Reply-To: <171026.patch.2b13878dac64@nixpkgs.nixlore.dev>
References: <171026@nixpkgs.nixlore.dev> <171026.patch.2b13878dac64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171026#discussion_r863154971
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bchd/default.nix b/pkgs/applications/blockchains/bchd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildGoModule rec {
> +  pname = "BCHD";
> +  version = "0.18.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gcash";
> +    repo = "bchd";
> +    rev = "3bca12e80873c91cccc84cd7093f796a6a937df5";

```suggestion
    rev = "v${version}";
```
