From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsd: symlink conf file to /etc/nsd
Date: Fri, 26 Jun 2020 18:10:14 +0000
Message-ID: <91514.c650321568@nixpkgs.nixlore.dev>
In-Reply-To: <91514@nixpkgs.nixlore.dev>
References: <91514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91514#issuecomment-650321568
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks a lot for your changes! One last request since you are already on it. The default config file path is wrong in the derivation. It’s missing the leading `/`, please be so kind and add it :smiley::

https://github.com/NixOS/nixpkgs/pull/91514/files#diff-a172753a317033e33503641d094d3636R14
