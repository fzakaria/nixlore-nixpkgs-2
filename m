From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaycwd: init at 0.0.1
Date: Mon, 22 Mar 2021 09:14:00 +0000
Message-ID: <117176.rc598538110@nixpkgs.nixlore.dev>
In-Reply-To: <117176.patch.ed94d899672e@nixpkgs.nixlore.dev>
References: <117176@nixpkgs.nixlore.dev> <117176.patch.ed94d899672e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117176#discussion_r598538110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaycwd/default.nix b/pkgs/tools/wayland/swaycwd/default.nix
> @@ -0,0 +1,45 @@
> +{ pkgs, nim, stdenv, lib,
> +  enableShells ? [ "bash" "zsh" "fish" "sh" "posh" ]
> +}:
> +stdenv.mkDerivation {
> +    name = "swaycwd";
> +    version = "0.0.1";
> +
> +    src = pkgs.fetchFromGitLab {

```suggestion
    src = fetchFromGitLab {
```
