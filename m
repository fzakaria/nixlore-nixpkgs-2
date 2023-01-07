From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sat, 07 Jan 2023 11:50:37 +0000
Message-ID: <206559.c1374454351@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1374454351
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with:
> 
> ```
> alsa-pipe = symlinkJoin { name = "pipe-alsa"; paths = [ pipewire alsa-lib ]; };
> ```
> 
> as a dependency,

As a dependency **instead** of `alsa-lib`?
