From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert systemd-coredump and polkit static GIDs
Date: Mon, 27 Feb 2023 23:00:31 +0000
Message-ID: <218365.c1447243538@nixpkgs.nixlore.dev>
In-Reply-To: <218365@nixpkgs.nixlore.dev>
References: <218365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218365#issuecomment-1447243538
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why has the darwin builder such high priority that we regularly skip review times, etc for it?

When else has this ever occurred? Also: what do you mean by "skipping review times?"

> Why does the darwin **builder** even has polkit? Isn't polkit mainly used by desktop environment? A builder shouldn't have one.

See #208450.
