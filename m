From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2023-07-04
Date: Sat, 08 Jul 2023 15:45:39 +0000
Message-ID: <241586.c1627385532@nixpkgs.nixlore.dev>
In-Reply-To: <241586@nixpkgs.nixlore.dev>
References: <241586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241586#issuecomment-1627385532
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it is weird that we get the following on Linux:
> 
> ```
> Header "umfpack.h" has symbol "umfpack_dl_solve" : YES 
> Header "suitesparse/umfpack.h" has symbol "umfpack_dl_solve" : NO 
> ```

I can reproduce this on Linux with `clangStdenv`.
