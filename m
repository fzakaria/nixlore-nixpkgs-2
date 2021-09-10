From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: add Microsoft account support
Date: Fri, 10 Sep 2021 18:19:15 +0000
Message-ID: <137147.c917113932@nixpkgs.nixlore.dev>
In-Reply-To: <137147@nixpkgs.nixlore.dev>
References: <137147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137147#issuecomment-917113932
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leo60228 I'm unable to get your changes to work.

I ran `nix-build --argstr msaClientID <some client id> -A multimc https://github.com/leo60228/nixpkgs/archive/refs/heads/mmc-microsoft.tar.gz`, then `./result/bin/multimc` and the button to add a Mojang account is greyed out. Could you double-check? I'm fairly certain my command should build the derivation properly. I also made sure to kill any previously running multimc.
