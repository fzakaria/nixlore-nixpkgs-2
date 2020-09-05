From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice: Templates for LibreOffice Impress
Date: Sat, 05 Sep 2020 10:25:02 +0000
Message-ID: <94753.rc483936757@nixpkgs.nixlore.dev>
In-Reply-To: <94753.patch.8c04023b88fe@nixpkgs.nixlore.dev>
References: <94753@nixpkgs.nixlore.dev> <94753.patch.8c04023b88fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94753#discussion_r483936757
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/plugins.nix b/pkgs/applications/office/libreoffice/plugins.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, ruby.devEnv, zip }:

You'll probably need something like
```suggestion
{ stdenv, fetchFromGitHub, ruby, zip }:
```
