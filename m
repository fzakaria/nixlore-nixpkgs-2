From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solaar: TypeError: Argument 1 does not allow None as a value
Date: Fri, 09 Apr 2021 00:05:04 +0000
Message-ID: <118622.c816311309@nixpkgs.nixlore.dev>
In-Reply-To: <118622@nixpkgs.nixlore.dev>
References: <118622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118622#issuecomment-816311309
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suhr can you elaborate how you run this?
I was able to reproduce the issue with `nix-shell --pure`, but when I install in the system with `nix-env -iA` it works. It's something with xdg and icons discovery and I wasn't able to fix this, probably some specific XDG variable or desktop environment variable must be set to properly discover icons.
