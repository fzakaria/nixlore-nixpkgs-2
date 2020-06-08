From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing desktop file for ranger
Date: Mon, 08 Jun 2020 18:58:33 +0000
Message-ID: <89432.c640811466@nixpkgs.nixlore.dev>
In-Reply-To: <89432@nixpkgs.nixlore.dev>
References: <89432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89432#issuecomment-640811466
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Manager doesn't do anything with desktop files.

If `~/.nix-profile` is a broken link it might possibly mean that the packages are installed through `users.users.<name?>.packages`.

In any case I think this is not a bug. Since the package was installed into a user profile it will not show up in `/run/current-system/sw/share/applications`, which belongs to the system profile.
