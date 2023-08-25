From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yash: 2.54 -> 2.55
Date: Fri, 25 Aug 2023 16:01:14 +0000
Message-ID: <251361.c1693584167@nixpkgs.nixlore.dev>
In-Reply-To: <251361@nixpkgs.nixlore.dev>
References: <251361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251361#issuecomment-1693584167
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`getoptions` does not build anymore with this.
I think that `getoptions` does not build anymore because it tests itself against `yash` and that test broke by the update.

I am not sure how to proceed, `getoptions` maintainer @matrss should decide this!
