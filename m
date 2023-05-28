From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fiano: init at 1.2.0
Date: Sun, 28 May 2023 17:55:06 +0000
Message-ID: <232715.rc1208613558@nixpkgs.nixlore.dev>
In-Reply-To: <232715.patch.e8d796f8abcb@nixpkgs.nixlore.dev>
References: <232715@nixpkgs.nixlore.dev> <232715.patch.e8d796f8abcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232715#discussion_r1208613558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fiano/default.nix b/pkgs/tools/misc/fiano/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "fiano";
> +
> +  version = "1.2.0";

```suggestion
  pname = "fiano";
  version = "1.2.0";
```
