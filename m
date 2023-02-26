From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa has a huge amount of dependants
Date: Sun, 26 Feb 2023 11:05:30 +0000
Message-ID: <218232.c1445330996@nixpkgs.nixlore.dev>
In-Reply-To: <218232@nixpkgs.nixlore.dev>
References: <218232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218232#issuecomment-1445330996
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> libgbm = mesa_22_3_5;
> ```

> That's basically what I was thinking, yes. Maybe we can just build libgbm as its own package, but that doesn't seem to be well supported upstream right now.

If building separately is difficult, would it be an option to create "virtual" top-level packages that symlink the libs/headers/...? That way it becomes more clear when which package is needed, as it will simply fail.
