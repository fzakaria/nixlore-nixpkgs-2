From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: 78.0.2 -> 79.0, 68.10.0esr -> 68.11.0esr, 78.1.0esr [High security fixes]
Date: Sun, 02 Aug 2020 10:53:14 +0000
Message-ID: <94421.c667658577@nixpkgs.nixlore.dev>
In-Reply-To: <94421@nixpkgs.nixlore.dev>
References: <94421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94421#issuecomment-667658577
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting to release-20.03: I gave up on FF 79 (feel free to try), so for now I made it default to ESR 78 in ea0b3dd.  In particular I noticed that ESR 68 is planned to end support a bit earlier than NixOS 20.03, so perhaps 78 will become the only compiled FF that we support in there in September.
