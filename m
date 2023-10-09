From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `gnu = true;` fails due to `services.xserver.startGnuPGAgent` no longer being an option.
Date: Mon, 09 Oct 2023 06:47:29 +0000
Message-ID: <258877.c1752429045@nixpkgs.nixlore.dev>
In-Reply-To: <258877@nixpkgs.nixlore.dev>
References: <258877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258877#issuecomment-1752429045
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module doesn't make sense at all. GNU stuff and non-GNU ones usually can't fully replace each other, and it's up to the users to decide which one to use.
