From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: remove noop override
Date: Thu, 20 Jul 2023 20:00:41 +0000
Message-ID: <239666.c1644522556@nixpkgs.nixlore.dev>
In-Reply-To: <239666@nixpkgs.nixlore.dev>
References: <239666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239666#issuecomment-1644522556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we are having to ship a very large Cargo.lock for this.

That's a non-issue for the git repo since that file is deduplicated and was previously used by `libdeltachat`.
So you're concerned about the download size when running `nix-channel --update`?
