From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audacity fails: cannot write to `/run/user/1000`
Date: Sun, 19 Mar 2023 12:03:15 +0000
Message-ID: <221992.c1475227903@nixpkgs.nixlore.dev>
In-Reply-To: <221992@nixpkgs.nixlore.dev>
References: <221992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221992#issuecomment-1475227903
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Notably, it really is `user` not `usr`. Are you on NixOS? Perhaps I could try deleting the entire `/run/user/1000`?
