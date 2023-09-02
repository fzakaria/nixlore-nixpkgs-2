From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Sat, 02 Sep 2023 12:19:29 +0000
Message-ID: <252045.c1703817273@nixpkgs.nixlore.dev>
In-Reply-To: <252045@nixpkgs.nixlore.dev>
References: <252045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252045#issuecomment-1703817273
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I hit this and tracked it down to the `staging-next` merge in f900e733c1602b4c46064a9ef0514bb2345a8949. 

I see the fix hit `nixos-unstable-small` today and it works for me. :+1:
