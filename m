From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add (aws) s3 as media backend for Mastodon
Date: Sat, 17 Feb 2024 19:32:05 +0000
Message-ID: <202901.c1950290247@nixpkgs.nixlore.dev>
In-Reply-To: <202901@nixpkgs.nixlore.dev>
References: <202901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202901#issuecomment-1950290247
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having variables for this would be nice, but it is also easy enough to put these options in extra conf section.

This is how I have this deployed:

 https://github.com/georgyo/nix-conf/blob/c96147c8cfdd31fbf0c1640d4e91e3724fe34d86/hosts/hydra/mastodon/default.nix#L31
