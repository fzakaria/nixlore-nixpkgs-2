From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Bump `php81` and `php82`
Date: Mon, 17 Apr 2023 09:34:39 +0000
Message-ID: <226605.c1511015380@nixpkgs.nixlore.dev>
In-Reply-To: <226605@nixpkgs.nixlore.dev>
References: <226605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226605#issuecomment-1511015380
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flagging this as security related, it does look like a CVE ID has been issued but this seems to be very suspicious (to say the least) from the changelogs:

> Fixed oss-fuzz #57392 (Buffer-overflow in php_fgetcsv() with \0 delimiter and enclosure).
