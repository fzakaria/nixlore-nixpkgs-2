From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 5.2.0 -> 5.3.0
Date: Tue, 23 Aug 2022 03:59:19 +0000
Message-ID: <187943.r1081432002@nixpkgs.nixlore.dev>
In-Reply-To: <187943@nixpkgs.nixlore.dev>
References: <187943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187943#pullrequestreview-1081432002
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to update the packages that use `buildBazelPackage` with `bazel_5`, see the ofborg failures for examples of what change to look for, you can repro them by running `nix-build -A bazel_5.tests`.
