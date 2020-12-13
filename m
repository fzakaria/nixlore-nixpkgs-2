From: "gstrauss" <gstrauss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: wrong permssions for .well-known/acme-challenge/* / 403
Date: Sun, 13 Dec 2020 11:38:53 +0000
Message-ID: <106603.c743994979@nixpkgs.nixlore.dev>
In-Reply-To: <106603@nixpkgs.nixlore.dev>
References: <106603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106603#issuecomment-743994979
X-GitHub-Login: gstrauss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3. lighttpd supports TLS-ALPN-01 ("acme-tls/1") since lighttpd 1.4.53, and that challenge type is supported by the `dehydrated` client, among others.  [lighttpd TLS-ALPN-01](https://redmine.lighttpd.net/projects/lighttpd/wiki/HowToSimpleSSL)
