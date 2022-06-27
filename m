From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Mon, 27 Jun 2022 05:59:05 +0000
Message-ID: <179159.c1166905320@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1166905320
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I addressed all of your comments. Decided to comment the `secure` dependencies entirely as they don't seem relevant anymore. As mentioned by @azuwis, `cryptography` and `idna` are dependencies of `pyopenssl` and looking at `certifi` it seems they are only used in tests for `pyopenssl` [[1]](https://github.com/urllib3/urllib3/search?q=%22from+cryptography%22)
