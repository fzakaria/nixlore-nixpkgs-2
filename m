From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hspell: fix cross-platform build issues
Date: Fri, 11 Sep 2020 09:57:29 +0000
Message-ID: <96896.c690996229@nixpkgs.nixlore.dev>
In-Reply-To: <96896@nixpkgs.nixlore.dev>
References: <96896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96896#issuecomment-690996229
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried updating the package to the latest version:
> 
> https://github.com/jtojnar/nixpkgs/pull/new/hspell-1.4
> 
> Could you please try if the situation is not better there?

I tried that already, but it not only has the same issues, it actually introduces new ones when linking against `zlib` that I don't currently have the time to figure out.
