From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Sun, 23 Apr 2023 16:20:03 +0000
Message-ID: <99280.c1519103367@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1519103367
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've actually never used `nix-env`, but looking at your command, it seems like you didn't quote the Nix expression, so maybe try doing that?

Also, in general I'd recommend using a dev shell instead of `nix-env`, see https://nixos.wiki/wiki/Development_environment_with_nix-shell.  It makes it easier to create a reproducible environment for a specific project.
