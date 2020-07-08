From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox start crashes in sway while checking if it's default browser or not.
Date: Wed, 08 Jul 2020 21:54:42 +0000
Message-ID: <90436.c655778132@nixpkgs.nixlore.dev>
In-Reply-To: <90436@nixpkgs.nixlore.dev>
References: <90436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90436#issuecomment-655778132
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 
> 
> This might be a NixOS issue. I'm not sure how Firefox implements this, but if they don't use a library it could be due to a missing reference for `xdg-settings`, etc (that could e.g. be confirmed with `strace`).

I guess thats exactly it, same problem with Chromium. Opening an issue for it #92751.
