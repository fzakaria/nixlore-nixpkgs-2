From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Sun, 01 Jan 2023 20:51:33 +0000
Message-ID: <208478.c1368532012@nixpkgs.nixlore.dev>
In-Reply-To: <208478@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#issuecomment-1368532012
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rephrasing the blurb slightly and fixing the typo:
> 
> ```
> # These goals ensure that final packages and final stdenv are built
> # exclusively using nixpkgs package definitions and don't depend
> # on bootstrapTools (via direct references, inclusion
> # of copied code, or code compiled directly by bootstrapTools).
> ```

Applied this wording.

> I think this PR is good other than some other minor typos.

 Thank you!
