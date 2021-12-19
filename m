From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Sun, 19 Dec 2021 17:12:54 +0000
Message-ID: <103997.c997427679@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-997427679
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 
> Somebody confirm that meta.tag should indeed be removed as well

I am unable to find a package that uses `meta.tag`.

I asked @7c6f434c about advantages of using the `update-walker.sh`. Maybe someone could tell how to proceed here: https://github.com/7c6f434c/nixpkgs-email/issues/1

What about files called `default.upstream`? are they not needed if `meta.updateWalker` is not set?
same about `meta.downloadRegExpr`?
