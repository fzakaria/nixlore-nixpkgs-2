From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_matrix-synapse.plugins.matrix-synapse-s3-storag?= =?utf-8?q?e-provider:_add_missin=E2=80=A6?=
Date: Tue, 05 Sep 2023 12:28:35 +0000
Message-ID: <249278.c1706528354@nixpkgs.nixlore.dev>
In-Reply-To: <249278@nixpkgs.nixlore.dev>
References: <249278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249278#issuecomment-1706528354
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact diff from #229192 was working at one point, but then (between testing and the PR being merged) the `matrix-synapse` attribute was replaced with a wrapper.
The only change needed is replacing matrix-synapse with matrix-synapse-unwrapped, but I also appreciate the cleanup.
