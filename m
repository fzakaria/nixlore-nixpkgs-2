From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: recommended-proxy-headers.conf is included both globally and when using proxy_pass
Date: Tue, 06 Aug 2024 15:21:06 +0000
Message-ID: <156956.c2271555580@nixpkgs.nixlore.dev>
In-Reply-To: <156956@nixpkgs.nixlore.dev>
References: <156956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156956#issuecomment-2271555580
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect that when I set recommendedProxySettings to false in the per site config that it would revert those back but that does not appear to be the case.

I agree that this is a pretty weird behavior if you don't know nginx but this is how nginx works after all. Not sure if we should change this or change the documentation. :slightly_frowning_face:
