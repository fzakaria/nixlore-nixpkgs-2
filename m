From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.0.6 -> 3.0.7
Date: Fri, 01 Jul 2022 13:03:32 +0000
Message-ID: <179774.r1026191773@nixpkgs.nixlore.dev>
In-Reply-To: <179774@nixpkgs.nixlore.dev>
References: <179774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179774#pullrequestreview-1026191773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/libsoup/3.0/libsoup-3.0.7.news) in libsoup from 3.0.6 to 3.0.7 look okay:

> * Fix leak in SoupAuthNTLM [Milan Crha]
> * Fix constructing SoupAuthNTLM objects [Milan Crha]
> * Disable mutual negotiation in SoupAuthNegotiate [Michael Catanzaro]
> * http2: Do not advertise the `h2` protocool for proxy connections [Carlos Garcia Campos]
> * http2: Remove left-over headers when HTTP/1 redirects to HTTP/2 [Carlos Garcia Campos]
> * http2: Handle HTTP_1_1_REQUIRED error [Carlos Garcia Campos]
> * http2: Read request bodies synchronously for sync requests [Carlos Garcia Campos]
> * http2: Properly handle server sending shut down GOAWAY [Carlos Garcia Campos]
> * tests: Remove dependency on Apache's PHP module [Carlos Garcia Campos]
> * tests: Depend upon Apache's http2 module [Carlos Garcia Campos]

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
