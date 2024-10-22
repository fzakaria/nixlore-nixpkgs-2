From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: better compatibility with entreprise WiFi networks
Date: Tue, 22 Oct 2024 13:51:44 +0000
Message-ID: <219390.c2429351235@nixpkgs.nixlore.dev>
In-Reply-To: <219390@nixpkgs.nixlore.dev>
References: <219390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219390#issuecomment-2429351235
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this patch should be included in the new 2.11 version so I can probably close this PR
```
окт 22 15:50:07 NotThink wpa_supplicant[46518]: wlp3s0: CTRL-EVENT-EAP-PEER-ALT depth=0 DNS:radius.uns.ac.rs
окт 22 15:50:07 NotThink wpa_supplicant[46518]: wlp3s0: CTRL-EVENT-EAP-PEER-ALT depth=0 DNS:www.radius.uns.ac.rs
окт 22 15:50:07 NotThink wpa_supplicant[46518]: SSL: SSL3 alert: write (local SSL3 detected an error):fatal:internal error
окт 22 15:50:07 NotThink wpa_supplicant[46518]: OpenSSL: openssl_handshake - SSL_connect error:0A00014D:SSL routines::legacy sigalg disallowed or unsupported
```
despite that the package still seems to be broken
