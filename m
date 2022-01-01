From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Sat, 01 Jan 2022 12:16:10 +0000
Message-ID: <150491.c1003551131@nixpkgs.nixlore.dev>
In-Reply-To: <150491@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#issuecomment-1003551131
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bootctl update part can be partially solved by setting the graceful flag, however this would hide other failures.

Yeah, that is what I found as well. It is one of those changes that I still want to investigate as it really makes automated installs/updates harder.
