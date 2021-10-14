From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sickgear:_0.24.15_=E2=86=92_0.25.11?=
Date: Thu, 14 Oct 2021 23:44:32 +0000
Message-ID: <141654.c943843659@nixpkgs.nixlore.dev>
In-Reply-To: <141654@nixpkgs.nixlore.dev>
References: <141654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141654#issuecomment-943843659
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait so the SickBeard.py was being copied for the NixOS service. So there was one sickbeard service and depending on the package it would use sickbeard, sickgear or sickrage. So this change breaks the service.
