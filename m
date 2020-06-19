From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgpg-error fails to cross-compile
Date: Fri, 19 Jun 2020 20:17:34 +0000
Message-ID: <91016.c646845538@nixpkgs.nixlore.dev>
In-Reply-To: <91016@nixpkgs.nixlore.dev>
References: <91016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91016#issuecomment-646845538
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
683004d092e6c4b5dc68d40684e8ecf65c87c1fc is the first bad commit
commit 683004d092e6c4b5dc68d40684e8ecf65c87c1fc
Author: zowoq <59103226+zowoq@users.noreply.github.com>
Date:   Sun May 31 00:29:33 2020 +1000

    libgpgerror: 1.36 -> 1.38
```
bisect confirms that the problem did happen at a recent version update
