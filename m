From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: some http3 module fixes
Date: Tue, 25 May 2021 22:52:32 +0000
Message-ID: <121880.c848320359@nixpkgs.nixlore.dev>
In-Reply-To: <121880@nixpkgs.nixlore.dev>
References: <121880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121880#issuecomment-848320359
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really in favor of just disabling reuseport. AFAIR, you can only specify it once in the config, but that means it will just be enabled. So basically, it just needs to be specified in the first http3 listening directive.
