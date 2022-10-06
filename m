From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 04:02:08 +0000
Message-ID: <189539.rc988529887@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r988529887
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/Cargo.toml b/pkgs/build-support/node/fetch-npm-deps/Cargo.toml
> @@ -0,0 +1,19 @@
> +[package]
> +name = "prefetch-npm-deps"
> +version = "0.1.0"
> +edition = "2021"

Might be a good idea to set `license` here?
