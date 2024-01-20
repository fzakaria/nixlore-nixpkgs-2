From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Sat, 20 Jan 2024 09:53:09 +0000
Message-ID: <260241.c1902052284@nixpkgs.nixlore.dev>
In-Reply-To: <260241@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#issuecomment-1902052284
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sdht0 I've gone ahead and rebased, resolved conflicts, and cleaned up the git history in my branch: https://github.com/NixOS/nixpkgs/compare/master...ElvishJerricco:nixpkgs:systemd-boot-xbootldr

The only significant conflict was a slight refactor of `systemd-boot-builder.py`, so I edited the changes to adhere to that refactor. Do you mind if I push that to this PR?
