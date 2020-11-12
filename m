From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix static build
Date: Thu, 12 Nov 2020 05:08:50 +0000
Message-ID: <103270.c725840783@nixpkgs.nixlore.dev>
In-Reply-To: <103270@nixpkgs.nixlore.dev>
References: <103270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103270#issuecomment-725840783
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, doesn't work for me, I still have to keep both my hacks in

My bad, LIBTOOLFLAGS doesn't seem to work for me either. I think it makes sense to return to the original commit minus the `static` argument.
