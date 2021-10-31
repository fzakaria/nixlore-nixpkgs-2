From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS Studio - "Show Recordings" fails to open file browser (`GLIBC_2.33` not found)
Date: Sun, 31 Oct 2021 17:40:36 +0000
Message-ID: <143911.c955762881@nixpkgs.nixlore.dev>
In-Reply-To: <143911@nixpkgs.nixlore.dev>
References: <143911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143911#issuecomment-955762881
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>/run/current-system/sw/bin/kde-open5: /nix/store/jsp3h3wpzc842j0rz61m5ly71ak6qgdn-glibc-2.32-54/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/3drz007zp3w7bksw73rnv1xry1pa1js1-libX11-1.7.2/lib/libX11.so.6)

I can't reproduce this. On my end it uses xdg-open with the directory as an argument.
