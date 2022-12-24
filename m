From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd_be crashes in 22.11
Date: Sat, 24 Dec 2022 11:05:22 +0000
Message-ID: <205859.c1364510601@nixpkgs.nixlore.dev>
In-Reply-To: <205859@nixpkgs.nixlore.dev>
References: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859#issuecomment-1364510601
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been unable to reproduce this issue because I primarily use ldap. From the stack trace, it seems the crash is inside samba libs, not sssd. I'm now setting up Samba AD DC to test.
