From: "CarlHMitchell" <CarlHMitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Wed, 06 Dec 2023 03:49:59 +0000
Message-ID: <223932.c1842039630@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#issuecomment-1842039630
X-GitHub-Login: CarlHMitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that systemd bug is fixed at least as of Systemd v254. [This PR](https://github.com/systemd/systemd/pull/27554) merged & fixed it. Nixpkgs 23.11 includes that version of Systemd, so this should be unblocked.
