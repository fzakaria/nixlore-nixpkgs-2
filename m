From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/networkmanager:_make_basePackages_configu?= =?utf-8?q?rable,_rename_packages=E2=80=A6?=
Date: Wed, 06 Oct 2021 06:47:23 +0000
Message-ID: <140666.c935592270@nixpkgs.nixlore.dev>
In-Reply-To: <140666@nixpkgs.nixlore.dev>
References: <140666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140666#issuecomment-935592270
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I get this correctly, the passthru stuff should be added to each networkmanager package? I can try to do this also in this PR.
I did the split between base/extra-packages only because of backwards compatiblity. maybe a solution with stateVersion and a single packages option would be nicer?
