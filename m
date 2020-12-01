From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: 4.12.6 -> 4.13.3
Date: Tue, 01 Dec 2020 22:07:29 +0000
Message-ID: <105486.c736850659@nixpkgs.nixlore.dev>
In-Reply-To: <105486@nixpkgs.nixlore.dev>
References: <105486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105486#issuecomment-736850659
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 It looks like the issue on darwin was fixed on samba master: https://gitlab.com/samba-team/samba/-/commit/53a1d034f3e47ed3c5ec4f9b6ca0d2d695e8d873#39819601027099d9f300b2c257f529bac01b4ae2

I modified the patch to apply to 4.13.2 and included it in the build. Could you please verify if this fixes the issue?
