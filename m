From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Mon, 28 Mar 2022 17:39:09 +0000
Message-ID: <165781.c1080952755@nixpkgs.nixlore.dev>
In-Reply-To: <165781@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#issuecomment-1080952755
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice, thanks for the explanation.

Regarding the licences:
[ zlib lgpl3Only ] -> Were the licences of the two dependencies. But I guess, they are already defined in the dependency packages.
So I think "[ cc-by-nc-40 ]" would be correct?

When I switch from "--run" to "--chdir" as you suggested, then nix-build fails:
"Builder called die: makeWrapper doesn't understand the arg --chdir"
