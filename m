From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce target host ssh roundtrip by moving `systemd-run` logic out of `nixos-rebuild`
Date: Fri, 03 Nov 2023 01:56:16 +0000
Message-ID: <258974.c1791802217@nixpkgs.nixlore.dev>
In-Reply-To: <258974@nixpkgs.nixlore.dev>
References: <258974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258974#issuecomment-1791802217
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only is it another roundtrip, it also adds another `sudo` invocation with `--use-remote-sudo`. A simple `nixos-rebuild boot` can require entering the password three times, users with a security key must enter a PIN or confirm user presence three times, etc.
