From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: direnv doesn't install completely (shell is not hooked)
Date: Thu, 04 May 2023 11:17:53 +0000
Message-ID: <229645.c1534588923@nixpkgs.nixlore.dev>
In-Reply-To: <229645@nixpkgs.nixlore.dev>
References: <229645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229645#issuecomment-1534588923
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell does not provide mechanism to do that and it might be also breaking user's expectations.

You can use home-manager in nix to enable direnv for your configuration:
