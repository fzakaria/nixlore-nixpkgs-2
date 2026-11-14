From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why aren't certificates from security.pki used in the cacert package or some fetchers?
Date: Sat, 14 Nov 2026 19:53:35 +0000
Message-ID: <101119.c6883313559@nixpkgs.nixlore.dev>
In-Reply-To: <101119@nixpkgs.nixlore.dev>
References: <101119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101119#issuecomment-6883313559
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *believe* this has been resolved: setting `NIX_SSL_CERT_FILE`, as documented at https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-fetchers-proxy, allows you to specify the certificates for use by fetchgit.
