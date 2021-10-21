From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codec2: 1.0.0 -> 1.0.1
Date: Thu, 21 Oct 2021 22:58:55 +0000
Message-ID: <142377.c949062155@nixpkgs.nixlore.dev>
In-Reply-To: <142377@nixpkgs.nixlore.dev>
References: <142377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142377#issuecomment-949062155
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a patch handling the codec2 update for gnuradio-3.8 (either directly or from another distribution)?
> 
> It looks like this is due to SWIG being unable to handle the `_Complex` type in `freedv_api.h`. I’ll try to find a solution for this.

I think this problem should ultimately be fixed in SWIG itself, but swapping the `_Complex` and `float` keywords solves the issue for now.
