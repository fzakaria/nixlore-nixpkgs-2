From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: fix darwin build
Date: Mon, 07 Jun 2021 18:52:51 +0000
Message-ID: <126082.c856178390@nixpkgs.nixlore.dev>
In-Reply-To: <126082@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082#issuecomment-856178390
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now renamed `lispPackages.nyxt` to `lispPackages.nyxt-unwrapped` for more clarity and updated the release notes accordingly. This should have minimal effect because most users would have `nyxt` installed instead.

Also rebased to fix the merge conflict in the release notes.
