From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Tue, 25 Apr 2023 11:21:59 +0000
Message-ID: <224457.c1521622017@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1521622017
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade of Nix to 2.12 has a breaking (unintentional?) change to the language regarding JSON serialization of floats. I don't know whether or not it's a dealbreaker for NixOS 23.05, but I wanted to highlight it regardless.

https://github.com/NixOS/nix/issues/8259
