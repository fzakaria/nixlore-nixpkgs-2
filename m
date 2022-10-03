From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't login with LDAP on stable
Date: Mon, 03 Oct 2022 16:44:45 +0000
Message-ID: <194249.c1265738896@nixpkgs.nixlore.dev>
In-Reply-To: <194249@nixpkgs.nixlore.dev>
References: <194249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194249#issuecomment-1265738896
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the point where it is solved

It's from #183717, and it isn't backported

https://github.com/NixOS/nixpkgs/pull/183717/commits/1a35b5aacb88c0fe3160c78e2ef43430eac42252#diff-a978e1441b38e12f4d684ab4f8cf2f1cbf5836629de4d41e30d0d5335adcde2e
