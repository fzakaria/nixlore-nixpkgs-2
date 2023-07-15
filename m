From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 20:29:48 +0000
Message-ID: <243673.c1636880351@nixpkgs.nixlore.dev>
In-Reply-To: <243673@nixpkgs.nixlore.dev>
References: <243673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243673#issuecomment-1636880351
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something seems wrong here, and that doesnt seem to be a issue with source code

It is very likely the Makefile. It tries to search for an `arm64` (which architecture we are building on) directory in the output of the x86 (which we are building for) kernel.
