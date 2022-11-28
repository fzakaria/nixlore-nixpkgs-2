From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vortex mod manager
Date: Mon, 28 Nov 2022 05:21:02 +0000
Message-ID: <147228.c1328560947@nixpkgs.nixlore.dev>
In-Reply-To: <147228@nixpkgs.nixlore.dev>
References: <147228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147228#issuecomment-1328560947
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got started on [a branch](https://github.com/NixOS/nixpkgs/pull/203404), but it's currently failing to build:

> Error: Couldn't find any versions for "node-gyp" that matches "^9.0.0" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.

Not sure what to do about this, as I've no idea about node-gyp and little experience with Yarn. If anyone else is up for it, feel free to fork and ideally add yourself as a maintainer @K1aymore @natto1784 @meutraa.
