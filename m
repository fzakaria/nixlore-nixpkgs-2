From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] nixos/orjail: Add module for orjail
Date: Fri, 29 Apr 2022 10:45:00 +0000
Message-ID: <160341.c1113164337@nixpkgs.nixlore.dev>
In-Reply-To: <160341@nixpkgs.nixlore.dev>
References: <160341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160341#issuecomment-1113164337
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things don't work yet:
- The `orjail` script checks for EUID which has to be 0 and fails. Don't know on how to get it to work with security.wrappers
- <strike>Resolving domain names often fails in `firejail` sandbox https://github.com/orjail/orjail/issues/91</strike>
