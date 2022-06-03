From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Fri, 03 Jun 2022 19:41:01 +0000
Message-ID: <171069.c1146301659@nixpkgs.nixlore.dev>
In-Reply-To: <171069@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#issuecomment-1146301659
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, taking a look at 0.62.2.

Seems like fluent-bit previously ran into the same FORTIFY_SOURCE issue:

https://github.com/NixOS/nixpkgs/blob/48aef08805325040427fb3b765b8156d42449fa4/pkgs/tools/misc/fluent-bit/default.nix#L40-L41

This seems to fix those builds, so I'll do the same for these packages unless there's a better fix
