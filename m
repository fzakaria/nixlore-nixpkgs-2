From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Isabelle fails to build image with HOL-Library
Date: Fri, 02 Oct 2020 22:21:21 +0000
Message-ID: <99399.c702982396@nixpkgs.nixlore.dev>
In-Reply-To: <99399@nixpkgs.nixlore.dev>
References: <99399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99399#issuecomment-702982396
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That also doesn't work, as the parameters available in the configure script changed over time. AFAICS, the old version doesn't support specifying pypkgdir, which is why the old definition uses a custom install phase. I think that the gcc errors would also show up if we took the current definition and modified that, though.
