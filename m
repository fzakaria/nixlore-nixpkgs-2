From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.4 -> 2.7.5
Date: Thu, 03 Jun 2021 18:46:32 +0000
Message-ID: <125538.c854096431@nixpkgs.nixlore.dev>
In-Reply-To: <125538@nixpkgs.nixlore.dev>
References: <125538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125538#issuecomment-854096431
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see a reason for it to fail that way and the tarball should be verified after download, right?

correct, or else you would get a sha mismatch

>  I'll close everything and try to build again, brb

I mean, it looks like it was a concurrency issue. doing `--cores 1` for the build should make it more deterministic.
