From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: remove bundled plugins and themes
Date: Sun, 15 Jan 2023 11:39:44 +0000
Message-ID: <210873.c1383127214@nixpkgs.nixlore.dev>
In-Reply-To: <210873@nixpkgs.nixlore.dev>
References: <210873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210873#issuecomment-1383127214
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agreed, I was hesitant to do too much work in this one change, lest it get shot down, but I think that having `services.wordpress.sites.<name>.themes` default to just `pkgs.wordpressPackages.themes.twentythree`, and then we can bump that as needed or at major version bumps.
