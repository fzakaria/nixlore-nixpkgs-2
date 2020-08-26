From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.12.2 -> 0.12.3
Date: Wed, 26 Aug 2020 22:22:03 +0000
Message-ID: <96414.c681154137@nixpkgs.nixlore.dev>
In-Reply-To: <96414@nixpkgs.nixlore.dev>
References: <96414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96414#issuecomment-681154137
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq Fwiw there have been a bunch of issues in the past when they diverge due to subtle changes in the Go standard library, especially around underlying platform support. This is especially true of a release like go1.15 that changes a lot of networking, cryptography, and introduces new panics (e.g changes to context.WithXXX). I'd very much like to see us do the right thing here and mirror upstreams go version.
