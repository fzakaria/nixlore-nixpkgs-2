From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: set JAVA_HOME in wrapper to bundled version
Date: Wed, 24 Feb 2021 00:14:32 +0000
Message-ID: <112667.c784626617@nixpkgs.nixlore.dev>
In-Reply-To: <112667@nixpkgs.nixlore.dev>
References: <112667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112667#issuecomment-784626617
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an unfortunate change, because I want to build using OpenJDK 11 and I am no longer able to without setting the JDK path to the path to `jdk11` in the Nix store. Before it would default to JAVA_HOME which was exactly what I wanted.
