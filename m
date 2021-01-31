From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda packages are incompatible with -Werror
Date: Sun, 31 Jan 2021 13:06:51 +0000
Message-ID: <111460.c770379936@nixpkgs.nixlore.dev>
In-Reply-To: <111460@nixpkgs.nixlore.dev>
References: <111460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111460#issuecomment-770379936
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on the library level, a good idea would probably to collect all agda options in the nix expression, and propagate them to the dependencies. That way, changing an option will change the dependency, and cause it to rebuild cleanly as a different derivation.
