From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Zero_Hydra_Failures?=
Date: Mon, 22 May 2023 19:33:12 +0000
Message-ID: <230712.c1557829666@nixpkgs.nixlore.dev>
In-Reply-To: <230712@nixpkgs.nixlore.dev>
References: <230712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230712#issuecomment-1557829666
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we have branched off in `release-23.05` the beta release for NixOS 23.05. 

All fixes for Zero Hydra Failures must have the `backport release-23.05` or the `backport staging-23.05` label for being routed for 23.05.

Security updates should still go, in addition, to `backport release-22.11` or `backport staging-22.11` until the end of June.
