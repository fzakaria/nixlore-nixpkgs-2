From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gSpeech: 0.9.2 -> 0.10.1
Date: Sat, 18 Jul 2020 10:44:41 +0000
Message-ID: <91718.c660464202@nixpkgs.nixlore.dev>
In-Reply-To: <91718@nixpkgs.nixlore.dev>
References: <91718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91718#issuecomment-660464202
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mothsART does it actually work for you?

I built it with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 91718"`, but it does not work.

Example from readme `gspeech-cli -i "mon chat s'appelle maurice"` gives no output and `gspeech` starts no GUI (Pantheon desktop). Same with previous version.
