From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: add "fetchConfigured" for fetching only things required for the build
Date: Sat, 11 Jul 2020 13:14:08 +0000
Message-ID: <92302.c657060605@nixpkgs.nixlore.dev>
In-Reply-To: <92302@nixpkgs.nixlore.dev>
References: <92302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92302#issuecomment-657060605
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds really useful. I wonder if it should become the default?

Currently, there's a lot of packages in nixpkgs removing stuff in their `fetchAttrs.preInstall`, and some of this could probably be removed, leading to more binary reproducibility of the `bazel fetch` phase.
