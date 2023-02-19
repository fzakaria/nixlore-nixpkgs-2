From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gmic:_3.2.0_=E2=86=92_3.2.1?=
Date: Sun, 19 Feb 2023 10:32:20 +0000
Message-ID: <217086.c1435951262@nixpkgs.nixlore.dev>
In-Reply-To: <217086@nixpkgs.nixlore.dev>
References: <217086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217086#issuecomment-1435951262
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a bug in gmic so much as it's an update to gmic to align it with the breaking changes in CImg. It compiled gmic and darktable fine for me. The other libraries need to be updated as well, but I'm not a C++ developer and I'm also not the maintainer (or a users) of any of these depending projects so I'm not that interested personally in figuring out how to make them work. Stopping progress isn't great either as there are other fixes in gmic here too.
