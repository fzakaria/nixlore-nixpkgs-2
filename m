From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Thu, 11 Jan 2024 13:13:23 +0000
Message-ID: <223064.c1887139249@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1887139249
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a change like this has been discussed before and weren't happy about arbitrarily picking one of the packages, despite the possibility that some non-derivation attributes differ, such as `meta`, `tests`, or most things from `passthru`.
In many cases that won't be a problem, but in the remaining ones it's horrific.
