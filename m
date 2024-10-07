From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Mon, 07 Oct 2024 16:42:46 +0000
Message-ID: <150655.c2397414475@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-2397414475
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using https://github.com/hedronvision/bazel-compile-commands-extractor to try and generate `compile_commands.json`
I noticed it is effectively the same failure....

For now I've been manually replacing clang -> clang++ in the compile commands to get the correct stdlib linked in.
