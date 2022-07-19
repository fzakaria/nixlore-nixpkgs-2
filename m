From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: load client config from /etc, not the nix store
Date: Tue, 19 Jul 2022 12:34:01 +0000
Message-ID: <182080.c1188997537@nixpkgs.nixlore.dev>
In-Reply-To: <182080@nixpkgs.nixlore.dev>
References: <182080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182080#issuecomment-1188997537
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amended to make the tests rely on client config, so that they will fail if openldap isn't reading `/etc/ldap.conf` from the right place.
