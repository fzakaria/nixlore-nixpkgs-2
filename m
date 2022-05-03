From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 03 May 2022 14:49:03 +0000
Message-ID: <170953.c1116189614@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#issuecomment-1116189614
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you successful? Let me know if you need help with this.

Sorry for the wait, I ran into https://github.com/NixOS/nixpkgs/issues/165246 so ended up waiting for `./generate.sh` a couple of times before I found out about it and used the `url insteadOf` workaround.

I think I'm mostly done! Got all the node dependencies (apparently) working, but I'm having trouble building the frontend itself.

The frontend code (including `package.json`, which seems to be read at build time) is located in the `frontend`directory, not in the `src` root (pic attached), and I'm not sure how I should override this (neither `sourceRoot` nor any `pre*` or `post*` hook seem to affect the build).

![image](https://user-images.githubusercontent.com/5727578/166477669-1a6f6158-baea-4bdd-8741-2ca3e0f62fd9.png)


I've pushed my current changes now (including the generated `node-packages.nix`).


Thanks for all your help!

About the merge conflict: I just rebased to master on my machine, just waiting ./generate.sh again (ugh), to push the changes.
