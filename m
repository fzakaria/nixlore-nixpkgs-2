From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ZFS: Ask for stage 2 encryption passwords using systemd-ask-password
Date: Tue, 23 Jun 2020 10:45:22 +0000
Message-ID: <91344.c648063655@nixpkgs.nixlore.dev>
In-Reply-To: <91344@nixpkgs.nixlore.dev>
References: <91344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91344#issuecomment-648063655
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a bit of trouble testing this with legacy mountpoints. It asks for the passphrase during boot just fine, but I'm testing with `(import ./nixos { ... }).vm`, which wipes out `fileSystems` declarations. But `keystatus` says `available`, so I can't imagine it wouldn't work.
