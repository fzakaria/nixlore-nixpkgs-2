From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `BUILD FAILED: Component #:SB-CGA not found, required by #<SYSTEM "nsb-cga">` issue while trying to use `sbclPackages.ncurses-clone-for-lem`
Date: Tue, 08 Aug 2023 23:26:20 +0000
Message-ID: <248034.c1670442943@nixpkgs.nixlore.dev>
In-Reply-To: <248034@nixpkgs.nixlore.dev>
References: <248034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248034#issuecomment-1670442943
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like maybe  a problem with:

https://github.com/quicklisp/quicklisp-controller/blob/124199d992349c1ed060e958fe627b5e48c0e430/depcheck.lisp#L36-L38
