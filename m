From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: Fix build on non-Linux
Date: Thu, 20 Jul 2023 12:29:55 +0000
Message-ID: <244371.c1643839338@nixpkgs.nixlore.dev>
In-Reply-To: <244371@nixpkgs.nixlore.dev>
References: <244371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244371#issuecomment-1643839338
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Done.

We could probably avoid the need for a mass rebuild by preserving the `postInstall` text content on Linux, but perhaps it’s not worth it.

How can I repro the need for `lib.getOutput`? Both it and just e.g. `.mount` eval okay for me and produce identical drvs.
