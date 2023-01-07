From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Sat, 07 Jan 2023 21:05:11 +0000
Message-ID: <208023.rc1064047040@nixpkgs.nixlore.dev>
In-Reply-To: <208023.patch.0092b9bc72e7@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.patch.0092b9bc72e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1064047040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/tuifimanager/default.nix b/pkgs/applications/file-managers/tuifimanager/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "GiorgosXou";
> +    rev = "v${version}";
> +    sha256 = "0i2yvvpmqpv7hwvsn83q16xdr7a0hv30w3jsvf2zxp2z2xr856s4";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ uni-curses ];

```suggestion
  propagatedBuildInputs = with python3Packages; [ unicurses ];
```
