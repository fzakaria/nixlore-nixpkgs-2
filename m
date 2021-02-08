From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Mon, 08 Feb 2021 14:32:35 +0000
Message-ID: <97726.c775191158@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-775191158
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu thanks for this PR, for me works :)

@doronbehar to make it work with gdm, use `pam.serivices.gdm`, looks like `login` is not enough, you can take a look to my dotfiles:
https://github.com/jlesquembre/dotfiles/blob/faece9e9b65c947ca9c676f2d60b9906281661f2/modules/common-configuration.nix#L364-L379
Not sure if relevant, but notice that I manage the gpg-agent with NixOS, not home-manager (although I use home-manager for the `.gnupg` files: https://github.com/jlesquembre/dotfiles/blob/faece9e9b65c947ca9c676f2d60b9906281661f2/home-manager/common.nix#L201-L215 )
