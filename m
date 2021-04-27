From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgt: init at 2021-04-07
Date: Tue, 27 Apr 2021 10:32:38 +0000
Message-ID: <120795.rc621081706@nixpkgs.nixlore.dev>
In-Reply-To: <120795.patch.90805dcaf0f4@nixpkgs.nixlore.dev>
References: <120795@nixpkgs.nixlore.dev> <120795.patch.90805dcaf0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120795#discussion_r621081706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kgt/default.nix b/pkgs/development/tools/kgt/default.nix
> @@ -0,0 +1,77 @@
> +{ lib, stdenv, fetchFromGitHub, bmake, libxslt, mandoc, cleanPackaging }:

```suggestion
{ lib, stdenv, fetchFromGitHub, bmake, cleanPackaging }:
```
