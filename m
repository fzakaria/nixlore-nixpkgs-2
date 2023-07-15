From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: set it as broken for kernel <= 5.4
Date: Sat, 15 Jul 2023 06:28:32 +0000
Message-ID: <243594.c1636683806@nixpkgs.nixlore.dev>
In-Reply-To: <243594@nixpkgs.nixlore.dev>
References: <243594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243594#issuecomment-1636683806
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the `versionAtLeast` and `versionOlder` functions, but I wish we could use an expression including the exact version string we need to deal with in the expression. This would make the code more readable and easier to understand for someone else who might need to read it later.
