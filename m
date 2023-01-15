From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Sun, 15 Jan 2023 17:15:26 +0000
Message-ID: <210469.c1383204311@nixpkgs.nixlore.dev>
In-Reply-To: <210469@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#issuecomment-1383204311
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed, without good facilities to test that the expected kind of audio gets back out of a system there's not much point.

what we could still do though is hardening this a bit, if you're up for it, just to be safe. we remember uPnP being notorious for accidental behaviour, locking down a service would probably be good. you could check `systemd-analyze security gmediarender.service` for suggestions and apply them as they are reasonable.
