From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prism: init at 0.1.1
Date: Thu, 06 May 2021 04:42:00 +0000
Message-ID: <121869.rc627073453@nixpkgs.nixlore.dev>
In-Reply-To: <121869.patch.2bee7fa739f2@nixpkgs.nixlore.dev>
References: <121869@nixpkgs.nixlore.dev> <121869.patch.2bee7fa739f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121869#discussion_r627073453
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/prism/default.nix b/pkgs/applications/video/prism/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:

```suggestion
{ stdenv, lib, buildGoModule, fetchFromGitHub }:
```
