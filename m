From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: init at 0.7.0
Date: Mon, 15 Mar 2021 11:33:34 +0000
Message-ID: <114221.rc594258958@nixpkgs.nixlore.dev>
In-Reply-To: <114221.patch.9d9603e3825b@nixpkgs.nixlore.dev>
References: <114221@nixpkgs.nixlore.dev> <114221.patch.9d9603e3825b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114221#discussion_r594258958
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace 'attrs>=18.2.0,<19.0.0' 'attrs>=18.2.0' \
> +      --replace 'numpy>=1.15,<2.0,!=1.19.4' 'numpy>=1.15,<2.0'
> +  '';
> +
> +  nativeBuildInputs = [ wrapQtAppsHook ];
> +
> +  buildInputs = [ qtbase ffmpeg ];

```suggestion
  buildInputs = [ ffmpeg qtbase ];
```
