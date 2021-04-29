From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Thu, 29 Apr 2021 23:32:10 +0000
Message-ID: <121061.rc623489560@nixpkgs.nixlore.dev>
In-Reply-To: <121061.r648758568@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev> <121061.r648758568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r623489560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, python3, fetchFromGitHub, awscli }:
> +with python3.pkgs;

```suggestion

```

This is not allowed. Please list the packages and functions individually.
