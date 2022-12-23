From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: don't fail if tmp dir exists
Date: Fri, 23 Dec 2022 13:05:33 +0000
Message-ID: <207345.c1363938147@nixpkgs.nixlore.dev>
In-Reply-To: <207345@nixpkgs.nixlore.dev>
References: <207345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207345#issuecomment-1363938147
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should be the addressee of the commit message? The commiter/commit or the program/package? I can find examples of both in the commit history and in the manual.

The only issue is with the format of the commit message, in the way that it should be like (according to the provided rules):
```
nixos/hydra: add bazBaz option

Dual baz behavior is needed to do foo.

nixos/nginx: refactor config generation
```

As you are adding a fix, you can write something like `tutanota-desktop: add fix`, then specify on the details `Adding fix to avoid errors if tmp directory exists`. But the point is that the commit message should have that format, which summarizes what has been done.
