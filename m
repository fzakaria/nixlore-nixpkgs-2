From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-man: init at unstable-2021-08-26
Date: Wed, 21 Sep 2022 21:02:11 +0000
Message-ID: <192296.rc976982938@nixpkgs.nixlore.dev>
In-Reply-To: <192296.patch.0015531ddc87@nixpkgs.nixlore.dev>
References: <192296@nixpkgs.nixlore.dev> <192296.patch.0015531ddc87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192296#discussion_r976982938
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-man/default.nix b/pkgs/tools/text/mdbook-man/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchFromGitHub, rustPlatform }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub }:
```
