From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME apps freezing and crashing
Date: Mon, 19 Jul 2021 13:49:09 +0000
Message-ID: <130574.c882563652@nixpkgs.nixlore.dev>
In-Reply-To: <130574@nixpkgs.nixlore.dev>
References: <130574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130574#issuecomment-882563652
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not encountered that. Could you get the stack trace by running `systemctl gdb` and `bt full` in there? (`environment.enableDebugInfo = true;` option or better https://github.com/edolstra/dwarffs to get debugging symbols would be useful too.)
