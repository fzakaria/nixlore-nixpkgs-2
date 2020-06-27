From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS power.ups module does not generate all needed config files
Date: Sat, 27 Jun 2020 19:15:05 +0000
Message-ID: <91681.c650606942@nixpkgs.nixlore.dev>
In-Reply-To: <91681@nixpkgs.nixlore.dev>
References: <91681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91681#issuecomment-650606942
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, should've read the whole module: I'm supposed to supply the missing /etc/nut files myself because it's unwise to keep them in the store (they could contain passwords and whatnot, I guess?).

Declaring (in the service definitions) the state directory to be `/var/lib/nut` but creating `/var/state/ups` for the purpose appears to be a real bug, though :)
