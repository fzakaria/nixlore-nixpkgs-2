From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sw_vers on the host and sw_vers from `darwin.DarwinTools` return different results when run on `macos-11`
Date: Thu, 30 Dec 2021 11:34:41 +0000
Message-ID: <152103.c1002990557@nixpkgs.nixlore.dev>
In-Reply-To: <152103@nixpkgs.nixlore.dev>
References: <152103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152103#issuecomment-1002990557
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is essentially a duplicate of https://github.com/NixOS/nixpkgs/issues/101229 - we need to update the macOS SDK on x86_64 from 10.12 to something more recent.

sw_vers on aarch64-darwin works as expected (because we are at SDK 11.x there)
