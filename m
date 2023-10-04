From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 04 Oct 2023 18:17:00 +0000
Message-ID: <259040.c1747410400@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1747410400
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-initrd is of course not a blocker at all, but I *would like* to try and finally get it feature complete so we can remove the "experimental" wording from the option description before release. It would allow us to start working towards making it the default in a future release. The biggest obstacle to this is probably the unsupported options in `luksroot.nix`, such as yubikey related things.
