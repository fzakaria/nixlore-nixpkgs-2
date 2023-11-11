From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script breaks bind mounted files
Date: Sat, 11 Nov 2023 17:46:56 +0000
Message-ID: <247065.c1806875993@nixpkgs.nixlore.dev>
In-Reply-To: <247065@nixpkgs.nixlore.dev>
References: <247065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247065#issuecomment-1806875993
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem like the kernel really shouldn't be preventing this, yes.

But it would still be preferable for changes to `/etc` to propagate to existing FHS environments, which they wouldn't even if the kernel allowed the bind mounts.
