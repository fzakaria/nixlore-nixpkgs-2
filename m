From: "mfarrugi" <mfarrugi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Fri, 16 Oct 2020 16:17:58 +0000
Message-ID: <98611.c710163718@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-710163718
X-GitHub-Login: mfarrugi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not relevant to this PR.

https://docs.bazel.build/versions/master/guide.html#running-bazel-in-an-airgapped-environment suggests that bazel should only need https://github.com/bazelbuild/bazel/blob/master/WORKSPACE#L144-L308 to work airgapped.  We are doing something different than `bazel build @additional_distfiles//:archives.tar` that, if the docs are to be believed, are downloading a superset of the necessary files.
