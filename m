From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Mon, 07 Feb 2022 01:53:47 +0000
Message-ID: <157197.c1030994755@nixpkgs.nixlore.dev>
In-Reply-To: <157197@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#issuecomment-1030994755
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to finally remove the link to ldc and added all the hooks u can imagine and the program is working. Now I gonna focus on writing the update script. I wanted to simply grab the version and hash from the PKGBUILD on arch since it is maintained by the dev behind btdu, which would ensure it would build, but I wonder if this is acceptable haha. Otherwise I might have to grab everything from github.
