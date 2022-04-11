From: "tljuniper" <tljuniper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: shellopts with execute + timeout
Date: Mon, 11 Apr 2022 18:06:08 +0000
Message-ID: <167838.c1095370418@nixpkgs.nixlore.dev>
In-Reply-To: <167838@nixpkgs.nixlore.dev>
References: <167838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167838#issuecomment-1095370418
X-GitHub-Login: tljuniper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems sensible, even if `machine.fail` is now more likely to pass for "wrong" reasons. Will have to look again later.

Thanks for taking a look.

Most of the existing `machine.fails` commands don't use a timeout so their behavior is not affected by this change. The tests that use `wait_until_fails` look fine. (chromium and vscodium are excluded)

@ofborg test xmonad sway jenkins zigbee2mqtt pinnwand dovecot docker-registry login mysql-backup rspamd udisks2 tinywl wiki-js turbovnc-headless-server collectd opensmtpd-rspamd opensmtpd cassandra_3_11
