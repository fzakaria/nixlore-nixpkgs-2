From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_buildFHSUserEnv{Chroot,Bubblewrap}:_link_gsetti?= =?utf-8?q?ngs-schemas_to_the_FHS=E2=80=A6?=
Date: Wed, 02 Mar 2022 23:22:45 +0000
Message-ID: <161739.c1057490213@nixpkgs.nixlore.dev>
In-Reply-To: <161739@nixpkgs.nixlore.dev>
References: <161739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161739#issuecomment-1057490213
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved `mkdir -p $out/share/glib-2.0/schemas` out of a if block to make sure it always exists
