From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build without valgrind
Date: Mon, 12 Jun 2023 08:08:01 +0000
Message-ID: <236688.c1586804016@nixpkgs.nixlore.dev>
In-Reply-To: <236688@nixpkgs.nixlore.dev>
References: <236688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236688#issuecomment-1586804016
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, because the error message - configuration stage - says:
```
Run-time dependency valgrind found: NO (tried pkgconfig)
```

Either way there is a switch, it is now broken and needs to be fixed or deleted. I opt for fix.
