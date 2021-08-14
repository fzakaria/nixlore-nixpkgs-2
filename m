From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcrypt.so.1: support newer hash types via libxcrypt
Date: Sat, 14 Aug 2021 14:25:47 +0000
Message-ID: <112371.c898901075@nixpkgs.nixlore.dev>
In-Reply-To: <112371@nixpkgs.nixlore.dev>
References: <112371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112371#issuecomment-898901075
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dottedmag Are you still working on this?

I propose that we get a new Hydra jobset so we can smoke out these deps (i.e. we push a jobset with glibc's libcrypt disabled and see what breaks)
