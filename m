From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base16-universal-manager: init at 1.0
Date: Fri, 07 May 2021 14:12:59 +0000
Message-ID: <121995.rc628243152@nixpkgs.nixlore.dev>
In-Reply-To: <121995.patch.dab5fdee8171@nixpkgs.nixlore.dev>
References: <121995@nixpkgs.nixlore.dev> <121995.patch.dab5fdee8171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121995#discussion_r628243152
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/base16-universal-manager/default.nix b/pkgs/applications/misc/base16-universal-manager/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +buildGoModule rec {
> +	pname = "base16-universal-manager";
> +  version = "1.0";
> +	src = fetchFromGitHub {
> +    owner = "pinpox";
> +    repo = "base16-universal-manager";
> +		rev = "v1.0";

```suggestion
		rev = "v${version}";
```
we generally use this to avoid repeating ourselves
