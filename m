From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: Add enableFramePointer option
Date: Fri, 17 Feb 2023 20:21:51 +0000
Message-ID: <216341.c1435225054@nixpkgs.nixlore.dev>
In-Reply-To: <216341@nixpkgs.nixlore.dev>
References: <216341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216341#issuecomment-1435225054
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to set it in `cc-wrapper` (as we do for `-O2` and `FORTIFY_SOURCE`). That way it would be a more visible deviation from upstream's default and would work for `clang`.
