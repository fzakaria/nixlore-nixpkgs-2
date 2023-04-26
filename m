From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbook: init at 1.4.6
Date: Wed, 26 Apr 2023 22:09:52 +0000
Message-ID: <228401.rc1178445061@nixpkgs.nixlore.dev>
In-Reply-To: <228401.patch.8928ef4aefc5@nixpkgs.nixlore.dev>
References: <228401@nixpkgs.nixlore.dev> <228401.patch.8928ef4aefc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228401#discussion_r1178445061
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/termbook/default.nix b/pkgs/tools/text/termbook/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, rustPlatform }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
```
