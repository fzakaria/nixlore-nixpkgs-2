From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: photoview
Date: Mon, 20 Feb 2023 01:33:50 +0000
Message-ID: <217236.c1436175888@nixpkgs.nixlore.dev>
In-Reply-To: <217236@nixpkgs.nixlore.dev>
References: <217236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217236#issuecomment-1436175888
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you use `buildNpmPackage` and not `node2nix`. It accepts a `patches` list so you should just be able to provide it there:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/node/build-npm-package/default.nix#L8
