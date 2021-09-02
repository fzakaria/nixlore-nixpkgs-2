From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.1.1 -> 8.2.0
Date: Thu, 02 Sep 2021 04:13:49 +0000
Message-ID: <136436.c911143591@nixpkgs.nixlore.dev>
In-Reply-To: <136436@nixpkgs.nixlore.dev>
References: <136436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136436#issuecomment-911143591
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`alsaLib` is an alias of `alsa-lib` (https://github.com/NixOS/nixpkgs/pull/126440), we probably don't want to change this back. And using the alias will make the CI fail.

https://github.com/NixOS/nixpkgs/blob/abfdb24af00d88abff4ed7184f45b0c0b8abf268/pkgs/top-level/aliases.nix#L46

Also will be nice to squash your commits into one.
