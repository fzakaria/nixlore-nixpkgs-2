From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: preload sqlcipher library from nixpkgs
Date: Wed, 28 Jul 2021 20:46:47 +0000
Message-ID: <131843.c888610128@nixpkgs.nixlore.dev>
In-Reply-To: <131843@nixpkgs.nixlore.dev>
References: <131843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131843#issuecomment-888610128
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I opted to not change the sqlcipher package directly and instead override it for signal to make sure we can use the exact same build features as the upstream signal npm package. I think this shouldn't cause any trouble now, we're building the same source with the same features enabled, we just need to keep an eye on upstream for changes going forward unfortunately.
