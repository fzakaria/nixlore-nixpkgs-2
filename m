From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.debugpy: 1.6.7.post1 -> 1.8.0
Date: Sun, 17 Sep 2023 20:28:48 +0000
Message-ID: <255379.c1722561478@nixpkgs.nixlore.dev>
In-Reply-To: <255379@nixpkgs.nixlore.dev>
References: <255379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255379#issuecomment-1722561478
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh oops looks like we still need to disable `test_flask_breakpoint_multiproc`! Was ok for v1.7.0, but broke again for v1.8.0.
