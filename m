From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modemmanager: 1.18.6 -> 1.18.10
Date: Sat, 23 Jul 2022 19:13:33 +0000
Message-ID: <172742.c1193174958@nixpkgs.nixlore.dev>
In-Reply-To: <172742@nixpkgs.nixlore.dev>
References: <172742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172742#issuecomment-1193174958
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is a no-op when the directory does not exist:

https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/blob/a8b9058a0c00dcaf6bde5fc7032e7f59169dd914/src/mm-dispatcher-connection.c#L205-206
