From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: impure glibc error when building formats
Date: Mon, 08 May 2023 04:15:42 +0000
Message-ID: <230519.c1537722179@nixpkgs.nixlore.dev>
In-Reply-To: <230519@nixpkgs.nixlore.dev>
References: <230519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230519#issuecomment-1537722179
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that the system function executes /bin/sh is governed by glibc. I remember this was discussed before, and there were issues with hardcoding `${bash}/bin/sh` in there.
