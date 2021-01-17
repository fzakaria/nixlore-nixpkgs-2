From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btnx: init at 2019-07-11
Date: Sun, 17 Jan 2021 08:42:02 +0000
Message-ID: <109554.rc559098360@nixpkgs.nixlore.dev>
In-Reply-To: <109554.patch.8c50c1ed1a65@nixpkgs.nixlore.dev>
References: <109554@nixpkgs.nixlore.dev> <109554.patch.8c50c1ed1a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109554#discussion_r559098360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/btnx-config/default.nix b/pkgs/applications/misc/btnx-config/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cdobrich";
> +    repo = pname;
> +    rev = "bbd99f5990de4a2c0d8ebcf5261867b1b5175ea6";
> +    sha256 = "1mb8dgghidsdr0nrbr3l0nm4x7lcpxbf07j35bn3kbjgvzlmbsb1";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
