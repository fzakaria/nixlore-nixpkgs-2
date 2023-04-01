From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 01 Apr 2023 21:13:54 +0000
Message-ID: <218331.c1493125347@nixpkgs.nixlore.dev>
In-Reply-To: <218331@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#issuecomment-1493125347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't use finalAttrs.pname in download urls in case overlays modify the package pname which would invalidate most likely the download url.
