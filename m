From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bazel-watcher
Date: Wed, 10 Jan 2024 12:51:08 +0000
Message-ID: <253706.c1884793503@nixpkgs.nixlore.dev>
In-Reply-To: <253706@nixpkgs.nixlore.dev>
References: <253706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253706#issuecomment-1884793503
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GOPROXY` is not set on the system outside the nix-shell and also does not seem to be set when the bazel command is executed within the nix-build.

On the same system, with bazelisk, `bazel-watcher` version 0.23.1 builds from source: `bazelisk build //cli/ibazel`
