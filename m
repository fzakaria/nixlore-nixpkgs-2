From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.35.1 -> 2.35.2
Date: Tue, 12 Apr 2022 22:27:29 +0000
Message-ID: <168412.c1097291744@nixpkgs.nixlore.dev>
In-Reply-To: <168412@nixpkgs.nixlore.dev>
References: <168412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168412#issuecomment-1097291744
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I also think that this doesn't affect only Windows. The GHSA is likely incorrect. E.g., one can define aliases in a Git configuration and those aliases can also call shell functions (plus there are hooks, pagers, etc. - but I didn't test anything). I haven't looked at the details though.

It only affects multi-user machines (but in theory it should affect single-user machines as well (you could still have NFS mounts, USB sticks, etc.)) and I don't find it surprising/important (but that obviously doesn't mean that we shouldn't fix it).

I've created https://github.com/NixOS/nixpkgs/pull/168418 for 21.11.
