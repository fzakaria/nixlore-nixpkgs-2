From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper change causes builds to fail on darwin - ld: Assertion failed
Date: Tue, 02 Feb 2021 09:54:54 +0000
Message-ID: <105573.c771514546@nixpkgs.nixlore.dev>
In-Reply-To: <105573@nixpkgs.nixlore.dev>
References: <105573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105573#issuecomment-771514546
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Um, actually that was probably too fast. Since bazel-watcher also uses the bazel tools/osx/xcode_configure.bzl it will eventually end up with the same linker error -- only now cannot even get so far.
