From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.LaTeXML: make into a texlive package
Date: Thu, 08 Apr 2021 12:56:17 +0000
Message-ID: <118743.c815801080@nixpkgs.nixlore.dev>
In-Reply-To: <118743@nixpkgs.nixlore.dev>
References: <118743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118743#issuecomment-815801080
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl when judging whether it is a good idea to use `tlType = "bin"` outside of texlive, please take a look at #118660 too, where I am doing the same for `mftrace`. I think it's a good idea here, because it lets you specify the dependencies correctly.
