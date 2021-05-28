From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgcrypt: init at 1.1.1
Date: Fri, 28 May 2021 09:50:08 +0000
Message-ID: <124248.rc641421934@nixpkgs.nixlore.dev>
In-Reply-To: <124248.patch.7c9bfb3f2c2c@nixpkgs.nixlore.dev>
References: <124248@nixpkgs.nixlore.dev> <124248.patch.7c9bfb3f2c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124248#discussion_r641421934
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/imgcrypt/default.nix b/pkgs/applications/virtualization/imgcrypt/default.nix
> @@ -0,0 +1,33 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +buildGoModule rec {
> +  pname = "imgcrypt";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "containerd";
> +    repo = "imgcrypt";

Opinionated change

```suggestion
    repo = pname;
```
