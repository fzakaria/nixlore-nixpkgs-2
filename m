From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csvs-to-sqlite: linking `click` version `7` explicitly to pass build
Date: Tue, 14 Sep 2021 15:13:36 +0000
Message-ID: <137442.c919247624@nixpkgs.nixlore.dev>
In-Reply-To: <137442@nixpkgs.nixlore.dev>
References: <137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137442#issuecomment-919247624
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Actually I moved the package to another location. But I'm unable to apply the patches to that package as you did in `watson`. If I apply these I just get an error: `error: anonymous function at /home/asbachb/dev/src/nix/nixpkgs/pkgs/tools/misc/csvs-to-sqlite/default.nix:1:1 called without required argument 'buildPythonPackage'`.
