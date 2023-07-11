From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python310Packages.traitlets:_cleanup_dependenci?= =?utf-8?q?es,_change_homepage_to=E2=80=A6?=
Date: Tue, 11 Jul 2023 23:53:54 +0000
Message-ID: <240412.c1631654483@nixpkgs.nixlore.dev>
In-Reply-To: <240412@nixpkgs.nixlore.dev>
References: <240412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240412#issuecomment-1631654483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebuild most of the failed packages from the above nixpkgs-review and 6 failures are related to spyder and their pinning on yapf, openvino fails because some ocl headers can't be found, pytest-infra fails because it can't find salt. In essence this should be good to merge.
