From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 0.8.0 -> 0.8.1
Date: Fri, 10 Mar 2023 11:24:56 +0000
Message-ID: <218843.c1463665611@nixpkgs.nixlore.dev>
In-Reply-To: <218843@nixpkgs.nixlore.dev>
References: <218843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218843#issuecomment-1463665611
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems a possible workaround is: `cargo test -- --test-threads=1` - how would I do that for nixpkgs?

EDIT: Found it, `checkFlags` oooh nice, and there's even `dontUseCargoParallelTests`
