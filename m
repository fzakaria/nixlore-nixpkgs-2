From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: build with openssl 3.0
Date: Wed, 19 Oct 2022 10:48:39 +0000
Message-ID: <196685.c1283806493@nixpkgs.nixlore.dev>
In-Reply-To: <196685@nixpkgs.nixlore.dev>
References: <196685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196685#issuecomment-1283806493
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Alright. Although I'd suggest starting with things with a lot of downstream dependencies. E.g. I just recently (might still be on staging) reverted my commit pinning krb5 (curl depends on this) to openssl_1_1.
