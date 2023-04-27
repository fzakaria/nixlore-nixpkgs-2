From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 10:31:33 +0000
Message-ID: <228374.c1525416479@nixpkgs.nixlore.dev>
In-Reply-To: <228374@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#issuecomment-1525416479
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > libc, and that's not something that triples encode (at least not the GNU-style ones
> 
>     * https://git.savannah.gnu.org/cgit/config.git/tree/config.sub#n1718
> 
>     * https://git.savannah.gnu.org/cgit/config.git/tree/config.guess#n1161

If you look at a little bit more of my sentence:

> **not having a** libc, and that's not something that triples encode

you'll see that I was not saying "triples don't encode which libc is in use".  I am making a more specific claim, which is that triples do not encode _absence_ of libc.  I looked at the same files you linked to verify I was correct about that.  I think it's strange too, but that's how it is.
