From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_globalprotect-openconnect:_use_ver_rev_instead_?= =?utf-8?q?of_commit_&_correct_sh=E2=80=A6?=
Date: Fri, 03 Dec 2021 22:59:28 +0000
Message-ID: <148381.r823180829@nixpkgs.nixlore.dev>
In-Reply-To: <148381@nixpkgs.nixlore.dev>
References: <148381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148381#pullrequestreview-823180829
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works great to connect to my corporate VPN!

I'm curious why you changed from `qmake` to `cmake` & if that's why the `substituteInPlace` stuff is no longer necessary, but that's just for my own edification -- I checked the resulting files and they definitely point into the store where they should.

Reviewed-by: jerith666 <jerith666@users.noreply.github.com>
