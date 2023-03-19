From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.8.13 -> 0.8.19
Date: Sun, 19 Mar 2023 19:10:05 +0000
Message-ID: <219240.c1475365037@nixpkgs.nixlore.dev>
In-Reply-To: <219240@nixpkgs.nixlore.dev>
References: <219240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219240#issuecomment-1475365037
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to patch the python script so it avoids requiring a tty, and added a few more check dependencies.

It's now at the point where it wants evmone to compile, and as I read the documentation I see it wants hera, too. Sigh. That's a much taller order than fixing the immediate build.
