From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocketbase: init at 0.4.2
Date: Fri, 19 Aug 2022 19:09:14 +0000
Message-ID: <187024.rc950493348@nixpkgs.nixlore.dev>
In-Reply-To: <187024.patch.5a4313dfa6bb@nixpkgs.nixlore.dev>
References: <187024@nixpkgs.nixlore.dev> <187024.patch.5a4313dfa6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187024#discussion_r950493348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/pocketbase/default.nix b/pkgs/development/web/pocketbase/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +buildGoModule rec {

```suggestion
}:

buildGoModule rec {
```
