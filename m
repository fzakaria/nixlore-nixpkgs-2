From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: Do not compress manual pages with xz(1)
Date: Thu, 26 May 2022 19:55:05 +0000
Message-ID: <174733.c1138953082@nixpkgs.nixlore.dev>
In-Reply-To: <174733@nixpkgs.nixlore.dev>
References: <174733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174733#issuecomment-1138953082
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue only manifests when using mandoc(1) which does not support xz compression.
`documentation.man.man-db.enable = true;` works fine, which is probably why this went unnoticed for so long.

Shameless ping of the mandoc maintainers:  @bb010g @ramkromberg @sternenseemann
