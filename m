From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Sat, 09 Dec 2023 11:03:41 +0000
Message-ID: <257100.c1848374012@nixpkgs.nixlore.dev>
In-Reply-To: <257100@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#issuecomment-1848374012
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed @infinisil's remark, rebased onto master and also fixed an evaluation error in `trivial.nix` (I dropped the `rec` in there and a newly added function (`mirrorFunctionArgs`) broke because of that).

Any final remarks or can we merge @roberth @lheckemann @infinisil ?
