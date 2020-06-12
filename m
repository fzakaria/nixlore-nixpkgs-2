From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Fri, 12 Jun 2020 11:22:03 +0000
Message-ID: <90115.c643219047@nixpkgs.nixlore.dev>
In-Reply-To: <90115@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#issuecomment-643219047
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly, the client certificate was no longer requested by our smtpd postfix configuration and this is why you remove the `smtpd_tls_CAfile` option. Is it correct?

The configuration is for validating client certificates which is not enabled (smtpd_tls_ask_ccert) by default or NixOs.

> By default (see smtpd_tls_ask_ccert), client certificates are not requested, and smtpd_tls_CAfile should remain empty.

http://www.postfix.org/postconf.5.html#smtpd_tls_CAfile
