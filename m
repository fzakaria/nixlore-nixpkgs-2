From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 26 Oct 2023 06:45:47 +0000
Message-ID: <259040.c1780509649@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1780509649
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As For DDE(deepin desktop environment) 

DDE 20 is not maintained by deepin currently, and most components will not get updated

DDE 23 is still in beta release and there will be no stable version in the short term. Beta 3 will be released next year, and it is likely that the stable version will be available in 2025.
Many components are being rewritten or ready to be rewritten, such as a [new window manager](https://github.com/vioken/waylib) based on wlroots, new dock/launcher/control-center based on qml， abandon go package and use c++ to reimplement...

archlinux and UbuntuDDE have ported DDE 23, and I tend not to wait for stable to be released. This will take too long as DDE 20 is already outdated

Actually, I don't want to block 23.11 Release. It would be acceptable to merge on 24.05 (unstable), but I do need to request reviews. The effective feedback received of PR https://github.com/NixOS/nixpkgs/pull/257400  is too few
