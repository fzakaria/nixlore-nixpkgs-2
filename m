From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Program linked to the wrong libc.so.6 after updated nixpkgs flake input to 23.05 (version `GLIBC_ABI_DT_RELR' not found)
Date: Fri, 23 Jun 2023 09:51:05 +0000
Message-ID: <239111.c1604028402@nixpkgs.nixlore.dev>
In-Reply-To: <239111@nixpkgs.nixlore.dev>
References: <239111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239111#issuecomment-1604028402
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using `rustls` is just making the program independent of `glibc`

Are you sure about that?  I find it hard to believe that the final result doesn't use libc at all...
