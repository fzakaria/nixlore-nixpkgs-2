From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Mon, 06 Dec 2021 23:31:28 +0000
Message-ID: <148779.c987363123@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-987363123
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macvim supports python 3 already. It uses a flag `usePython27` (default `false`) for whether to use python 2 instead. I don't actually know offhand why it has this flag, I'm pretty sure it had that when I first looked at the package. In any case, it's safe to remove.

(on a related note, its using `python37`, but the current packaged version (`snapshot-166`) documents support for python 3.8 instead, so it might be nice to update that)

Unfortunately I can't submit a PR for this as I have not received clearance from my current employer to contribute code to nixpkgs. This is also why macvim hasn't been updated in a while (the latest release is `snapshot-172`).
