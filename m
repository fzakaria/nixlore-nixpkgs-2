From: "nrdsp" <nrdsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sat, 23 Jul 2022 16:15:59 +0000
Message-ID: <182360.c1193149627@nixpkgs.nixlore.dev>
In-Reply-To: <182360@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#issuecomment-1193149627
X-GitHub-Login: nrdsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dear @nrdsp ,
> 
> adding a `package` option should be easy. Would you prefer we offer such an option? Just tell me and I'll push an updated branch. Do you think we should also package the original `cups-pdf` package? I remember building this package also before I discovered the improved fork, and I faintly remember it was quite easy and no difference to the forked package. So if you like `cups-pdf` packaged as well, just tell me and I'll add it to the branch, together with another vm test.

I would rather use the `cups-pdf-to-pdf` package than the original now that I'm aware of its existence. The option to choose from both packages should be easy to implement in the future if the need arises.
