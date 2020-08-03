From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add missing dependency on coreutils
Date: Mon, 03 Aug 2020 10:34:33 +0000
Message-ID: <94578.r459922684@nixpkgs.nixlore.dev>
In-Reply-To: <94578@nixpkgs.nixlore.dev>
References: <94578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94578#pullrequestreview-459922684
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not having coreutils in `$PATH` seems a bit extreme (though I haven't checked the default for systemd units) but it seems like a good idea anyway (at least until we can drop that `$LD_PRELOAD` hack).

Reviewed-by: primeos <primeos@users.noreply.github.com>
