From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rasdaemon: remove syslog.target dependency
Date: Sat, 11 Dec 2021 02:07:13 +0000
Message-ID: <150003.c991411911@nixpkgs.nixlore.dev>
In-Reply-To: <150003@nixpkgs.nixlore.dev>
References: <150003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150003#issuecomment-991411911
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they've always had their service file use the `-f` (same as `--foreground`) option
that file was checked in with the commit enabling `syslog` logging
https://github.com/mchehab/rasdaemon/commit/79abfdf0d8545dd6c33301484e9f47c8439d2522
(note, committed a month before syslog was deprecated -_-)
so the `After` line is probably only intended as a hint...
