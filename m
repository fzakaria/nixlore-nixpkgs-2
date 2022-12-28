From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Wed, 28 Dec 2022 00:33:46 +0000
Message-ID: <204031.c1366281328@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1366281328
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I meant "main convention" not conversation, typo. 

There's two topics here, the first is adding `xdg-utils` to the PATH which I have already done.

The second is exactly how to do so in the derivation. The suggestion was to make a variable called `binPath` to store the path in, which is then used later.
