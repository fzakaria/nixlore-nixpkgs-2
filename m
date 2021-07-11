From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Sun, 11 Jul 2021 21:22:51 +0000
Message-ID: <127461.c877863579@nixpkgs.nixlore.dev>
In-Reply-To: <127461@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#issuecomment-877863579
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nss dependency is from building libnm-crypto-nss, which after the restructuring gets built regardless of us using gnutls.

If we're already depending on nss, can we maybe drop the gnutls dependency then?
