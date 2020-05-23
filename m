From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable nixpkgs.php install error "error: this derivation has bad 'meta.outputsToInstall'"
Date: Sat, 23 May 2020 22:43:19 +0000
Message-ID: <88690.c633149877@nixpkgs.nixlore.dev>
In-Reply-To: <88690@nixpkgs.nixlore.dev>
References: <88690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88690#issuecomment-633149877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, just realized that this used to be an issue on `master` after several refactorings in the `php`-derivation and was fixed in #87138.

Since this has to be fixed by simply updating the `nix-channel` and I can't reproduce it as well, this should be safe to close now.
