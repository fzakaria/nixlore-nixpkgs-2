From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.33-45 -> 2.33-47
Date: Sat, 17 Jul 2021 20:19:19 +0000
Message-ID: <130412.r708967263@nixpkgs.nixlore.dev>
In-Reply-To: <130412@nixpkgs.nixlore.dev>
References: <130412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130412#pullrequestreview-708967263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.  I tested it a bit, though it seemed very unlikely to break anything, and picked directly to `staging-next` as c2d4ce2808, since it's a security fix and we're now rebuilding stdenv in there anyway.
