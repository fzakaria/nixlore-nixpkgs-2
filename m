From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox segfaults immediately when started (if using hardened NixOS profile)
Date: Mon, 14 Sep 2020 07:53:19 +0000
Message-ID: <97898.c691886312@nixpkgs.nixlore.dev>
In-Reply-To: <97898@nixpkgs.nixlore.dev>
References: <97898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97898#issuecomment-691886312
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that using the hardened profile (<nixpkgs/nixos/modules/profiles/hardened.nix>) has something to do with causing the segfault. Commenting that import out allows Firefox to start again. I'll do some more digging to see which option is the culprit when I have some more time.

On a side note: disabling the hardened profile also fixes a crash I was encountering with Spotify.
