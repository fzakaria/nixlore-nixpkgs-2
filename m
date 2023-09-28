From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo pretty test
Date: Thu, 28 Sep 2023 12:45:44 +0000
Message-ID: <257512.rc1340093506@nixpkgs.nixlore.dev>
In-Reply-To: <257512.patch.133f8ceabde8@nixpkgs.nixlore.dev>
References: <257512@nixpkgs.nixlore.dev> <257512.patch.133f8ceabde8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257512#discussion_r1340093506
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pretty-test/default.nix b/pkgs/development/tools/rust/cargo-pretty-test/default.nix
> @@ -0,0 +1,21 @@
> +{lib, fetchgit, stdenv, fetchFromGitHub, rustPlatform}:

Perhaps, these are unnecessary, and you could rewrite this to use fetchFromGitHub, since you're using a GitHub repo anyways?
```suggestion
{lib, fetchFromGitHub, rustPlatform}:
```
