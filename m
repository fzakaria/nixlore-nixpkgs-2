From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Fri, 07 Jul 2023 14:26:23 +0000
Message-ID: <240333.c1625495965@nixpkgs.nixlore.dev>
In-Reply-To: <240333@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1625495965
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### add options to optimize the output
> 
> Should we tell Bazel more about the target, like which instruction set extensions to target?

The `-c opt` flag should mean code is built with `-O2 -DNDEBUG`. The question of instruction set extensions remains but does not seem that urgent.
