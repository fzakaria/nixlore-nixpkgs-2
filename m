From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgresql isn't built with PAM, LDAP, mDNS support
Date: Sun, 24 Nov 2024 15:50:54 +0000
Message-ID: <243755.c2496080464@nixpkgs.nixlore.dev>
In-Reply-To: <243755@nixpkgs.nixlore.dev>
References: <243755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243755#issuecomment-2496080464
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ldapSupport` and `bonjourSupport` arguments have been added in #358238, so you can optionally build with those.
