From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_gmic-qt:_2.7.1_=E2=86=92_3.0.0?=
Date: Thu, 06 Jan 2022 05:49:33 +0000
Message-ID: <152884.c1006303028@nixpkgs.nixlore.dev>
In-Reply-To: <152884@nixpkgs.nixlore.dev>
References: <152884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152884#issuecomment-1006303028
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's probably because there's both an `Images` and an `images` directories in https://github.com/dtschump/gmic-community/tree/9a3694a9a23d4986ed2be20e998d62faf48bb70f/tutorial. Assuming the tutorial files aren't needed, you can remove them with an `extraPostFetch`.
