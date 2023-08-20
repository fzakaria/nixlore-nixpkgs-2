From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad.libraries.packages3d: reduce size to allow caching
Date: Sun, 20 Aug 2023 23:19:32 +0000
Message-ID: <248517.c1685422624@nixpkgs.nixlore.dev>
In-Reply-To: <248517@nixpkgs.nixlore.dev>
References: <248517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248517#issuecomment-1685422624
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is plain smaller than gzip etc.?

because that listing is with xz compression as used by Nix, which apparently doesn't do well on already compressed zip files
(i assume zip removes some redundancy that xz could have used more effectively)
