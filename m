From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trash doesn't work in Atom, Nemo, Nautilus
Date: Fri, 02 Jul 2021 03:54:53 +0000
Message-ID: <128026.c872692982@nixpkgs.nixlore.dev>
In-Reply-To: <128026@nixpkgs.nixlore.dev>
References: <128026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128026#issuecomment-872692982
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try something like `set $menu bash -ic 'wofi --show=drun --lines=10 --prompt="" | xargs swaymsg exec --'`. You are probably experiencing https://lwn.net/Articles/709769/.
