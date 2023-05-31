From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: print the offending keys when we detect duplicate sshd config keys.
Date: Wed, 31 May 2023 10:06:43 +0000
Message-ID: <234755.c1569894648@nixpkgs.nixlore.dev>
In-Reply-To: <234755@nixpkgs.nixlore.dev>
References: <234755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234755#issuecomment-1569894648
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tested it and it seems to work. Thanks a lot. 
The ideal scenarii would be: 
- that openssh REALLY checks its config
- that we modify the module to standardize the case, sadly the issue was raised too close to the release process so this change will do.
