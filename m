From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sourcehut.buildsrht fails to build
Date: Sun, 30 Oct 2022 02:02:42 +0000
Message-ID: <198478.c1296062516@nixpkgs.nixlore.dev>
In-Reply-To: <198478@nixpkgs.nixlore.dev>
References: <198478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198478#issuecomment-1296062516
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected this to https://github.com/NixOS/nixpkgs/pull/190487.

I don't know a lot about Python packaging. @FRidh would you have an idea? This project uses `distutils`, and I suspect that's why I get a different error when I try changing `format` to `other`, but I don't know why nothing ends up in `dist`.

For reference:

- Link to `setup.py`: https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/master/item/setup.py
- Successful build output from before the change: https://pastebin.com/1T6Ne2Ci
