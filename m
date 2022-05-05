From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 05 May 2022 23:00:27 +0000
Message-ID: <147486.rc866372930@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r866372930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -52,56 +28,61 @@ let
> [...]
> +    src = mosflmSrc;
> +
> +    dontBuild = true;
> +
> +    nativeBuildInputs = [ unzip makeWrapper ];
> +
> +    # The zip file you can download contains just one file and no directories, hence sourceRoot = "." since
> +    # the unpack phase expects a single (sub)directory in the zip file by default.

```suggestion
```
Thats fine, we don't need a lengthy comment for that.
