From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Wed, 10 Mar 2021 23:38:21 +0000
Message-ID: <114507.rc591957098@nixpkgs.nixlore.dev>
In-Reply-To: <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev> <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#discussion_r591957098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
> @@ -0,0 +1,48 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, python39Packages
> +, qt5

```suggestion
, qt5
, installShellFiles
```

required for installManPage
