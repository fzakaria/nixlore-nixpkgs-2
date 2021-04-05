From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3wsr: init at 1.3.1
Date: Mon, 05 Apr 2021 04:18:29 +0000
Message-ID: <117377.rc606910739@nixpkgs.nixlore.dev>
In-Reply-To: <117377.rc599769045@nixpkgs.nixlore.dev>
References: <117377@nixpkgs.nixlore.dev> <117377.rc599769045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117377#discussion_r606910739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wsr.nix b/pkgs/applications/window-managers/sway/wsr.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  cargoSha256 = "15wa03279lflr16a6kw7zcn3nvalnjydk9g6nj7xqxmc7zkpf0rm";
> +
> +  nativeBuildInputs = [ python3 ];
> +  buildInputs = [ libxcb ];
> +
> +  doCheck = false;

```suggestion
  # has no tests
  doCheck = false;
```
