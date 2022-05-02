From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools ca-certificates.crt helper
Date: Mon, 02 May 2022 06:09:28 +0000
Message-ID: <170906.rc862607553@nixpkgs.nixlore.dev>
In-Reply-To: <170906.patch.c9d8e34fc44c@nixpkgs.nixlore.dev>
References: <170906@nixpkgs.nixlore.dev> <170906.patch.c9d8e34fc44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170906#discussion_r862607553
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -292,7 +292,44 @@ The parameters relative to the base image have the same synopsis as described in
> [...]
>  
> -## shadowSetup {#ssec-pkgs-dockerTools-shadowSetup}
> +## Environment Helpers {#ssec-pkgs-dockerTools-helpers}
> +
> +Some packages expect certain files to be available globally.
> +When building an image from scratch (i.e. without `fromImage`), these files are missing.
> +`pkgs.dockerTools` provides some helpers to set up an environment with the necessary files.
> +You can just include them in the `contents` like this:

```suggestion
You can include them in the `contents` like this:
```
