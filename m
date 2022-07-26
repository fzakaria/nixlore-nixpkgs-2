From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Tue, 26 Jul 2022 05:00:58 +0000
Message-ID: <182058.c1195004626@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1195004626
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I don't care what the package is called.

But I think the bug here isn't the package name, it's the fact that name collisions cause jobs to be dropped silently.  Simply renaming the package is a band-aid; this will happen again somewhere else.  The way [it got this name](https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1107361774) in the first place is out of a desire to have the same name for jobs in both `release` and `release-cross`.
