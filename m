From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Enabling_GNOME=E2=80=99s_experimental_realtime-scheduling_u?= =?utf-8?q?nsets_LD=5FLIBRARY=5FPATH?=
Date: Thu, 10 Jun 2021 06:04:45 +0000
Message-ID: <90201.c858333454@nixpkgs.nixlore.dev>
In-Reply-To: <90201@nixpkgs.nixlore.dev>
References: <90201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90201#issuecomment-858333454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll only note that now the "conflict" in nixos between this option and configuring sane scanners, is documented thanks to https://github.com/NixOS/nixpkgs/pull/99697/files . Also, I think that sane and other scanning packages should get their environment altered in an override, and not as part of the whole system's environment. This would make _this_ a non-issue, but still keep https://github.com/NixOS/nixpkgs/issues/86730 an issue relevant for the realtime-scheduling option.
