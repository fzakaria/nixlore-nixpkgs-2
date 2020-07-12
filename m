From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bovo: init at 19.12.3
Date: Sun, 12 Jul 2020 19:41:27 +0000
Message-ID: <92974.c657266366@nixpkgs.nixlore.dev>
In-Reply-To: <92974@nixpkgs.nixlore.dev>
References: <92974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92974#issuecomment-657266366
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new package should be pulled into the top-level set. I can't link to it on GitHub because the file is too large, but look for a line beginning with `inherit (kdeApplications)` in `pkgs/top-level/all-packages.nix`.
