From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuview: init at 2.12.1
Date: Sat, 19 Mar 2022 19:46:04 +0000
Message-ID: <162765.rc830520415@nixpkgs.nixlore.dev>
In-Reply-To: <162765.patch.52221374e5b4@nixpkgs.nixlore.dev>
References: <162765@nixpkgs.nixlore.dev> <162765.patch.52221374e5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162765#discussion_r830520415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/yuview/default.nix b/pkgs/applications/video/yuview/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "IENT";
> +    repo = "YUView";
> +    rev = "v${version}";
> +    sha256 = "sha256-BQnlq6TBxGbwqn6lAZGBo4+2HeXdFYL33LKqKSXMvdY=";
> +  };
> +
> +  nativeBuildInputs = [ wrapQtAppsHook ];
> +  buildInputs = [ qmake ];

```suggestion
  nativeBuildInputs = [ qmake wrapQtAppsHook ];
```
