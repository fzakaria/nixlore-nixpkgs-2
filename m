From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/networkmanager:_make_basePackages_configu?= =?utf-8?q?rable,_rename_packages=E2=80=A6?=
Date: Wed, 06 Oct 2021 01:12:01 +0000
Message-ID: <140666.c935194710@nixpkgs.nixlore.dev>
In-Reply-To: <140666@nixpkgs.nixlore.dev>
References: <140666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140666#issuecomment-935194710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages are also included in `environment.etc` unconditionally so this will not be enough. We will need the `passthru` solution as described on the other PR.
