From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: 0.8.3 -> 0.9.1
Date: Mon, 13 Jun 2022 19:52:25 +0000
Message-ID: <177545.c1154366318@nixpkgs.nixlore.dev>
In-Reply-To: <177545@nixpkgs.nixlore.dev>
References: <177545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177545#issuecomment-1154366318
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a `withLdap` option which is `true` by default. Is this good or should it be disabled by default?
This is the first time I'm adding such an option, so I'm not sure how this is usually handled.

Also, I haven't actually tested the new LDAP functionality.
