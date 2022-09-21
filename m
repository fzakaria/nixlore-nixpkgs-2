From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-open-on-gh: init at 2.2.0
Date: Wed, 21 Sep 2022 20:59:51 +0000
Message-ID: <192295.rc976981198@nixpkgs.nixlore.dev>
In-Reply-To: <192295.patch.3f8909378416@nixpkgs.nixlore.dev>
References: <192295@nixpkgs.nixlore.dev> <192295.patch.3f8909378416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192295#discussion_r976981198
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-open-on-gh/default.nix b/pkgs/tools/text/mdbook-open-on-gh/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, rustPlatform }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub }:
```
