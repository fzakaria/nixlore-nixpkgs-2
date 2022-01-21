From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gost: init at 2.11.1
Date: Fri, 21 Jan 2022 02:35:43 +0000
Message-ID: <146956.rc789301674@nixpkgs.nixlore.dev>
In-Reply-To: <146956.patch.58b3a92eb31c@nixpkgs.nixlore.dev>
References: <146956@nixpkgs.nixlore.dev> <146956.patch.58b3a92eb31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146956#discussion_r789301674
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gost/default.nix b/pkgs/tools/networking/gost/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, buildGoModule }:

```suggestion
{ lib, fetchFromGitHub, buildGoModule }:
```
