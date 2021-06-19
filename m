From: "haze" <haze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sat, 19 Jun 2021 22:12:40 +0000
Message-ID: <95903.c864470111@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-864470111
X-GitHub-Login: haze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else having the issue I did, restarting the daemon after setting the new system configuration in the `/etc/nix/nix.conf` file worked with `sudo launchctl kickstart -k system/org.nixos.nix-daemon`
