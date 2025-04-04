From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dangerous race conditions and non-atomic procedures in luksroot.nix HMAC-SHA1 procedure leads to data loss
Date: Fri, 04 Apr 2025 21:51:04 +0000
Message-ID: <210329.c2779788181@nixpkgs.nixlore.dev>
In-Reply-To: <210329@nixpkgs.nixlore.dev>
References: <210329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210329#issuecomment-2779788181
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hugolgst Nope, I think this code should be removed from nixpkgs. systemd-initrd with systemd-cryptsetup is something better to use.
