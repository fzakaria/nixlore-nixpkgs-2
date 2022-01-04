From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprintd: 1.92.0 -> 1.94.1
Date: Tue, 04 Jan 2022 21:23:58 +0000
Message-ID: <153419.c1005180863@nixpkgs.nixlore.dev>
In-Reply-To: <153419@nixpkgs.nixlore.dev>
References: <153419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153419#issuecomment-1005180863
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set my flake to take `fprintd` and `libfprint` from your fork. Compiles successfully, and after a reboot I can login with my fingerprint, and I can also `sudo ls` which asks my fingerprint, and after giving it it runs `ls` successfully.

Seems to work. Thank you.
