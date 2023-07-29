From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.mkDerivation: propagate pc deps for GHC >= 9.4
Date: Sat, 29 Jul 2023 13:46:06 +0000
Message-ID: <245611.r1553286697@nixpkgs.nixlore.dev>
In-Reply-To: <245611@nixpkgs.nixlore.dev>
References: <245611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245611#pullrequestreview-1553286697
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am in favor. I haven't tested it on anything though.

I am wondering whether this affects packages which currently work without the workaround applied. And I am wondering if any of those packages could be affected by the too long argument list problem that I have been observing.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
