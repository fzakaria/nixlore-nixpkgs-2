From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: add aarch64-darwin to sources
Date: Fri, 29 Jul 2022 05:50:37 +0000
Message-ID: <178711.c1198905205@nixpkgs.nixlore.dev>
In-Reply-To: <178711@nixpkgs.nixlore.dev>
References: <178711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178711#issuecomment-1198905205
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kubukoz I think we shouldn't do this, if someone wants to use nix packages through rosetta they can always explicitly set `system` to `x86_64-darwin`, but if the package set is a mix of `x86_64-darwin` and `aarch64-darwin` someone who wants to avoid rosetta doesn't have a good way of doing so.

I can revert it if you agree.
