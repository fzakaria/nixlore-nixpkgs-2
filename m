From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Thu, 20 Jul 2023 11:48:24 +0000
Message-ID: <234672.c1643780508@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1643780508
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated by packaging only "mail-server" from stalwart. I called it "stalwart-mail-server". 

I didn't specify any "--package" flag to the build step, letting it build everything. I think we need at least "main", "cli" and "install".

the "nix-init" program detected a dependency on zstd and bzip2, so I left those in as is.

I didn't make the feature set customizable, leaving it for later potentially.

I didn't respect the pattern of passing darwin frameworks from all-packages. (I still don't understand why it should be done that way).

I just outlined areas where people might disagree/comment, let me know if anything.
