From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offpunk: init at 1.4
Date: Sun, 03 Jul 2022 18:49:45 +0000
Message-ID: <179888.c1173152345@nixpkgs.nixlore.dev>
In-Reply-To: <179888@nixpkgs.nixlore.dev>
References: <179888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179888#issuecomment-1173152345
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres wrote:
> OfBorg is failing - trying to write homeless-shelter.

yes, this is because of a passthru testVersion I added to the package. The problem is that offpunk 1.4 tried to create configuration files when asking for `--version`. This [has been fixed recently](https://notabug.org/ploum/offpunk/issues/2) but the fix isn't released yet.

I deleted the passthru test.
