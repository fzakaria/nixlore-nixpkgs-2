From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/networkmanager:_make_basePackages_configu?= =?utf-8?q?rable,_rename_packages=E2=80=A6?=
Date: Wed, 06 Oct 2021 17:35:41 +0000
Message-ID: <140666.c936758778@nixpkgs.nixlore.dev>
In-Reply-To: <140666@nixpkgs.nixlore.dev>
References: <140666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140666#issuecomment-936758778
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I hope I did the right thing with the passthrus. Marked is as draft for now, until some (maybe me?) can test it on an actual system.

Also I'm not sure if the split in basePackages + extraPackges is fine. Maybe we can write something in the release notes or add the packages depending on desktop environment so we have less complex code in the module.
