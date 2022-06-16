From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Thu, 16 Jun 2022 18:06:35 +0000
Message-ID: <176819.c1157984509@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1157984509
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dlopen isnt going to do anything unless patched. NixOS doesnt have dynamic libs in `/lib`

E.g.

https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook

---

fastfetch may be working but did you try an optional module? Or are you on a different distro that has some of these dynamic libs available?
