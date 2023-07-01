From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mouse-m908: init at 3.3
Date: Sat, 01 Jul 2023 14:26:18 +0000
Message-ID: <197661.rc1248860529@nixpkgs.nixlore.dev>
In-Reply-To: <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
References: <197661@nixpkgs.nixlore.dev> <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197661#discussion_r1248860529
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mouse-m908/default.nix b/pkgs/tools/misc/mouse-m908/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "mouse-m908";
> +  version = "3.3";
> +  tag = "v${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "dokutan";
> +    repo = "mouse_m908";
> +    rev = tag;

```suggestion
    rev = "v${version}";
```
