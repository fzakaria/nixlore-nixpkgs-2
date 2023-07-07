From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Fri, 07 Jul 2023 21:34:57 +0000
Message-ID: <209451.c1626174257@nixpkgs.nixlore.dev>
In-Reply-To: <209451@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#issuecomment-1626174257
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored into a standalone application instead of a python module. The upstream patch to the package has not been released as part of a tag/version bump so I have kept it in for now. When a new version of the package is released, it can be removed which I indicated in a comment.
