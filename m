From: "pocek" <pocek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl8690cdwlpr: Make it installable on x86_64-linux
Date: Sat, 28 Jan 2023 09:30:12 +0000
Message-ID: <212486.c1407354094@nixpkgs.nixlore.dev>
In-Reply-To: <212486@nixpkgs.nixlore.dev>
References: <212486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212486#issuecomment-1407354094
X-GitHub-Login: pocek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> This seems like a strange omission, because it works without a hitch.
> 
> In the line 34: `interpreter=${pkgs.pkgsi686Linux.glibc}/lib/ld-linux.so.2`, maybe was the reason for that :thinking:

In this regard this derivation is no different than e.g. mfcl2740dwlpr, which does have x86_64-linux in meta.platforms.
