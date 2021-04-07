From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Wed, 07 Apr 2021 15:34:11 +0000
Message-ID: <118018.c815012204@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-815012204
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I was confused by the nesting of tarballs. Your first approach was correct all along. Please revert and make sure to produce a deterministic tarball. The [original line](https://github.com/NixOS/nixpkgs/pull/118018#discussion_r605912436) looks ok.

No problem, it wasn't clear to me before testing it out either. I have now reverted the change and tested that it still works correctly.
