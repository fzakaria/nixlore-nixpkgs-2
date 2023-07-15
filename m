From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM doesn't work with fingerprint login (fprintd)
Date: Sat, 15 Jul 2023 03:25:06 +0000
Message-ID: <239770.c1636641184@nixpkgs.nixlore.dev>
In-Reply-To: <239770@nixpkgs.nixlore.dev>
References: <239770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239770#issuecomment-1636641184
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on 23.05 or unstable? - sddm 0.20 has been recently merged into unstable and is substantially different.
Fingerprints work fine on my system for VT login, sudo, screen-unlock, 1password, etc. but when `pam_fdpring.so` is enabled for sddm then I can not login through it using either way.
