From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.8
Date: Mon, 27 Jul 2020 08:15:43 +0000
Message-ID: <93793.c664192768@nixpkgs.nixlore.dev>
In-Reply-To: <93793@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793#issuecomment-664192768
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello :) I'm not a nixpkgs guru. But I would add two things:
1) Adding a package to top-level/all-packages isn't worth a separate commit, this change should go into `farge: init at 1.0.8`. I think instead it would make more sense to have two commits, `maintainers: add loafofpiecrust` (where you only add yourself to the maintainers list) and `farge: init at 1.0.8`.
2) This packages doesn't work for me on X11, it seems it needs `colorpicker` for that.
