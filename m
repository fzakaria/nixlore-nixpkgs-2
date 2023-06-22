From: "samchan0221" <samchan0221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Program linked to the wrong libc.so.6 after updated nixpkgs flake input to 23.05 (version `GLIBC_ABI_DT_RELR' not found)
Date: Thu, 22 Jun 2023 07:12:34 +0000
Message-ID: <239111.c1602124573@nixpkgs.nixlore.dev>
In-Reply-To: <239111@nixpkgs.nixlore.dev>
References: <239111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239111#issuecomment-1602124573
X-GitHub-Login: samchan0221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue solved by using `rustls` for reqwest btw, but I'd still leave this issues open because using `rustls` is just making the program independent of `glibc` but not actually solving the original problem.
