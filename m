From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shells installed via Nix are not included in `/etc/shells`
Date: Sun, 24 Oct 2021 11:27:41 +0000
Message-ID: <127924.c950306937@nixpkgs.nixlore.dev>
In-Reply-To: <127924@nixpkgs.nixlore.dev>
References: <127924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127924#issuecomment-950306937
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we should somehow make sure that if we set a shell for an user the corresponding `programs.${shell}.enable` is `true` also which seems like a better solution than just adding the package to `systemPackages`. However, this is probably not easy to solve in a clean fashion.

Can't the nixos modules for shells just look at the `shell` attribute of all users, and then default to true if a user has the shell set?
