From: "dasisdormax" <dasisdormax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Wed, 14 Apr 2021 07:32:45 +0000
Message-ID: <119018.c819298541@nixpkgs.nixlore.dev>
In-Reply-To: <119018@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#issuecomment-819298541
X-GitHub-Login: dasisdormax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for your suggestions. I added the compile settings for ARM and other platforms.

I tested the changes by cross-compiling with `nix-build --arg crossSystem '(import <nixpkgs/lib>).systems.examples.aarch64-multiplatform' -A astc-encoder`. This worked, but I cannot test if the binary works as intended.
