From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: allow disabling common-config
Date: Sat, 12 Dec 2020 22:28:41 +0000
Message-ID: <106756.c743914096@nixpkgs.nixlore.dev>
In-Reply-To: <106756@nixpkgs.nixlore.dev>
References: <106756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106756#issuecomment-743914096
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favour of #90065 and use of `extraStructuredConfig = lib.mkForce {…}` to override all of common-config.
