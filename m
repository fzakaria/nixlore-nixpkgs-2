From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dovecot: 2.3.11.3 -> 2.3.13
Date: Mon, 04 Jan 2021 17:06:15 +0000
Message-ID: <108404.c754096440@nixpkgs.nixlore.dev>
In-Reply-To: <108404@nixpkgs.nixlore.dev>
References: <108404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108404#issuecomment-754096440
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 should work now. I've also added it to the test and added the actual dovecot test to the passthru.tests attribute set. I've compiled the fts xapian plugin locally but we also do not have enough tests for it (and I do not have a working setup with that plugin enabled, right now).
