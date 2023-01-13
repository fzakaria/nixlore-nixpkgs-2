From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dangerous race conditions and non-atomic procedures in luksroot.nix HMAC-SHA1 procedure leads to data loss
Date: Fri, 13 Jan 2023 08:05:27 +0000
Message-ID: <210329.c1381450960@nixpkgs.nixlore.dev>
In-Reply-To: <210329@nixpkgs.nixlore.dev>
References: <210329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210329#issuecomment-1381450960
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth The manual recovery is still a bad setup and I don't think it's much of an improvement. I should have said that it is destined to fail, one way or another. The user would have to boot into a recovery disk, then mount the drive, then `mv /mnt/crypt-storage/old.seed /mnt/crypt-storage/default` every time this happens.
