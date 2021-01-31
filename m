From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda packages are incompatible with -Werror
Date: Sun, 31 Jan 2021 13:08:42 +0000
Message-ID: <111460.c770380160@nixpkgs.nixlore.dev>
In-Reply-To: <111460@nixpkgs.nixlore.dev>
References: <111460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111460#issuecomment-770380160
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this approach, one could also offer a wrapped agda executable that applies the options given in nix. Then the user only needs to remember to add all such options in the nix expression, and not on the command line.
