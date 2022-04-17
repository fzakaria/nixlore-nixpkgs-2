From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: 3.0.3 -> 3.2.0
Date: Sun, 17 Apr 2022 17:55:26 +0000
Message-ID: <167940.c1100923843@nixpkgs.nixlore.dev>
In-Reply-To: <167940@nixpkgs.nixlore.dev>
References: <167940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167940#issuecomment-1100923843
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause seems to be that the `.pc` files in `tpm2-tss` contain an empty `Version:` field.

I'm trying to see if I can find a quick fix for that. Worst case we could just `sed` that in ourselves.
