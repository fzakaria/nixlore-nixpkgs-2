From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: fix hp-setup crash by adding proper NixOS PPD search path
Date: Sat, 09 Jan 2021 19:08:02 +0000
Message-ID: <108830.c757352985@nixpkgs.nixlore.dev>
In-Reply-To: <108830@nixpkgs.nixlore.dev>
References: <108830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108830#issuecomment-757352985
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't comment on all the other `sed`ing, but this would be better as a patch.  I'll switch it over.  Regarding `substituteAll`, it looks like `/var/lib/cups/path` is hard coded in a handful of places in Nixpkgs rather than being accessible by any specific Nix binding or NixOS option.
