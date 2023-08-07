From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python3Packages.glueviz: init at 1.14.1
Date: Mon, 07 Aug 2023 19:11:08 +0000
Message-ID: <208665.rc1286290317@nixpkgs.nixlore.dev>
In-Reply-To: <208665.patch.6dc88abad36f@nixpkgs.nixlore.dev>
References: <208665@nixpkgs.nixlore.dev> <208665.patch.6dc88abad36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208665#discussion_r1286290317
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glueviz/default.nix b/pkgs/development/python-modules/glueviz/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  version = "1.6.0";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "glue-viz";
> +    repo = "glue";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
