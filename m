From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: 20.03 -> 20.09 regression with opensmtpd
Date: Mon, 26 Apr 2021 20:51:37 +0000
Message-ID: <101389.c827138915@nixpkgs.nixlore.dev>
In-Reply-To: <101389@nixpkgs.nixlore.dev>
References: <101389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101389#issuecomment-827138915
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Totally forgot about this actually. It's been so long that @flokli's [comment](https://github.com/NixOS/nixpkgs/issues/101389#issuecomment-716143335) about using LoadCredential can and should be tested as a solution, as it's something that would work to fix the mentioned Postgres issues too.

I have to fix some bugs with the postfix tests too, was planning to do it this weekend and will do this at the same time if no one is in a rush for it.
