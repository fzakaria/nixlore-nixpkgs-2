From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:54:12 +0000
Message-ID: <256590.rc1340658330@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340478500@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340478500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340658330
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
> @@ -1,4 +1,18 @@
> -{ lib, stdenv, fetchFromGitHub, fetchurl, makeSetupHook, cmake, ninja, pkg-config, launchd, libdispatch, python3, libxml2, objc4, icu }:

Correct. It should have been removed when 8bee297 made the change to include the hook directly in CF’s output.
