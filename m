From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php drops mysqli plugin after several httpd reloads
Date: Tue, 31 May 2022 19:01:31 +0000
Message-ID: <175630.c1142536280@nixpkgs.nixlore.dev>
In-Reply-To: <175630@nixpkgs.nixlore.dev>
References: <175630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175630#issuecomment-1142536280
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just remembered that php81 is now available, so I tested with that and was **unable** to reproduce this bug with php81 instead of php80 as shown in my configuration.nix sample above.

So, apologies for pinging apache maintainers. I'll attempt to ping a couple php folks:

@drupol @jtojnar

Sorry I don't understand how to find the maintainers, so that's just a couple people with recent commits.
