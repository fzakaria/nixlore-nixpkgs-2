From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] inetutils: add patch for CVE-2022-39028
Date: Sun, 11 Sep 2022 03:24:31 +0000
Message-ID: <190586.c1242876897@nixpkgs.nixlore.dev>
In-Reply-To: <190586@nixpkgs.nixlore.dev>
References: <190586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190586#issuecomment-1242876897
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested telnetd with a simple systemd socket/unit pair, seems to be work correctly (and be patched after, but not before).
