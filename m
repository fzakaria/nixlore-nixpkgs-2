From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `definitionsWithLocations` to evaluated options
Date: Sat, 24 Sep 2022 10:09:30 +0000
Message-ID: <189836.c1256930598@nixpkgs.nixlore.dev>
In-Reply-To: <189836@nixpkgs.nixlore.dev>
References: <189836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189836#issuecomment-1256930598
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil, thanks for pointing out that `definitionsWithLocations` can be recovered by zipping `definitions` and `files`.
Primed by the name `files`, I actually assumed this variable only contained a set of files (i.e. a list without duplicates), seemingly even after reading the definition in `modules.nix`.

This is both an argument for this PR (it improves discoverability and usability) and against (adds redundancy).
