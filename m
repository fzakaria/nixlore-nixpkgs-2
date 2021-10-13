From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Wed, 13 Oct 2021 20:41:04 +0000
Message-ID: <141451.r779068467@nixpkgs.nixlore.dev>
In-Reply-To: <141451@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#pullrequestreview-779068467
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi!  It's always nice to see new platforms being added.  I've reviewed the changes in lib (I'm not an expert on the other parts of Nixpkgs being changed here), and I have some changes to request.

- Please maintain the alphabetical sorting in doubles.nix.

- When adding new architectures, we should add them to doubles.nix for all operating systems that support that architecture.  FreeBSD, OpenBSD, and NetBSD all appear to support sparc64.

- Please add a `filterDoubles` line in doubles.nix for sparc64.

- Going forward, I think platform examples contain the operating system name, because we support multiple operating systems (and hopefully increasingly so in future).  So I think "sparc64-linux" would be a better name than "sparc64".
