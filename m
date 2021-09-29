From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: Add secrets handling
Date: Wed, 29 Sep 2021 22:34:08 +0000
Message-ID: <139466.c930594613@nixpkgs.nixlore.dev>
In-Reply-To: <139466@nixpkgs.nixlore.dev>
References: <139466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139466#issuecomment-930594613
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the man pages for `sssd.conf` I wonder if we're better off adding a structured attribute set (`settings`) to replace the `config` option and then telling users to put secrets in `/etc/sssd/conf.d`. The man pages state that the configuration will be merged so that sounds like a pretty solid plan to me...

I'd be willing to put a PR like that together.
