From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blink: init at 0.9.2
Date: Sun, 19 Mar 2023 17:41:25 +0000
Message-ID: <215404.rc1141429178@nixpkgs.nixlore.dev>
In-Reply-To: <215404.patch.811e1cbaf364@nixpkgs.nixlore.dev>
References: <215404@nixpkgs.nixlore.dev> <215404.patch.811e1cbaf364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215404#discussion_r1141429178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/blink/default.nix b/pkgs/development/tools/blink/default.nix
> @@ -0,0 +1,59 @@
> +{ lib, stdenv, fetchFromGitHub
> +}:
> +

```suggestion
{ lib, stdenv, fetchFromGitHub }:
```
