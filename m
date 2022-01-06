From: "nezumi1503" <nezumi1503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x2goserver does not function: missing dependency?
Date: Thu, 06 Jan 2022 14:22:44 +0000
Message-ID: <104266.c1006629461@nixpkgs.nixlore.dev>
In-Reply-To: <104266@nixpkgs.nixlore.dev>
References: <104266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104266#issuecomment-1006629461
X-GitHub-Login: nezumi1503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a problem, even with an unstable channel:
`unknown backend  at /nix/store/k10b2dj6nh8kzv15wyhq2cvnjlv1dcry-perl-5.34.0-env/lib/perl5/site_perl/5.34.0/X2Go/Server/DB.pm line 63.

Compilation failed in require at /nix/store/cvydmsck3hvj94ymjkn6azl01fl4wlxs-x2goserver-4.1.0.3/bin/.x2golistsessions-wrapped line 26.

BEGIN failed--compilation aborted at /nix/store/cvydmsck3hvj94ymjkn6azl01fl4wlxs-x2goserver-4.1.0.3/bin/.x2golistsessions-wrapped line 26.`
