From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable nixpkgs.php install error "error: this derivation has bad 'meta.outputsToInstall'"
Date: Sat, 23 May 2020 21:27:12 +0000
Message-ID: <88690.c633142724@nixpkgs.nixlore.dev>
In-Reply-To: <88690@nixpkgs.nixlore.dev>
References: <88690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88690#issuecomment-633142724
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On which revision of `nixpkgs` did you see the `bad 'meta.outputsToinstall`-error? And does it also occur on the release channel?

The second log doesn't seem to be a bug though since this only occurs when several packages installed by `nix-env` have conflicting paths. Can you therefore please post the output of `nix-env -q`?
