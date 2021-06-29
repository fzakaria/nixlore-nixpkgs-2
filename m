From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.12 -> 5.13
Date: Tue, 29 Jun 2021 08:53:44 +0000
Message-ID: <128589.r694766591@nixpkgs.nixlore.dev>
In-Reply-To: <128589@nixpkgs.nixlore.dev>
References: <128589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128589#pullrequestreview-694766591
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to resolve https://gcc.gnu.org/bugzilla/show_bug.cgi?id=100379 (probably just patch all gcc versions)

As it is now, stdenv won't build.
