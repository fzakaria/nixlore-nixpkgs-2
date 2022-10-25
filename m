From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating OpenSSL breaks Nextcloud server 23/24/25 side encryption due to RC4 deprecation
Date: Tue, 25 Oct 2022 19:14:39 +0000
Message-ID: <197726.c1291022824@nixpkgs.nixlore.dev>
In-Reply-To: <197726@nixpkgs.nixlore.dev>
References: <197726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197726#issuecomment-1291022824
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ouch. We could maybe offer something like `php_openssl_legacy`? cc @NixOS/php

For that we'd need an `openssl_3` with a `openssl.conf` containing those settings and override that into `php`.
