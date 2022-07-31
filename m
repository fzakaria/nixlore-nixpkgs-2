From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] hadoop: security updates
Date: Sun, 31 Jul 2022 17:27:18 +0000
Message-ID: <181344.c1200466571@nixpkgs.nixlore.dev>
In-Reply-To: <181344@nixpkgs.nixlore.dev>
References: <181344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181344#issuecomment-1200466571
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has changed a lot in master, so a direct cherry-pick would fail. 8eee2ef95db2f820aa6c6f75f01e9f1010bda2cd wasn't a direct cherry-pick either, just a manual backport of the changes, with the added change of marking the aarch64 version as vulnerable separately. Sorry for the confusion.
