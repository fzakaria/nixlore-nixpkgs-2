From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 21 May 2021 16:16:26 +0000
Message-ID: <123279.c846075183@nixpkgs.nixlore.dev>
In-Reply-To: <123279@nixpkgs.nixlore.dev>
References: <123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123279#issuecomment-846075183
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For libxml2, maybe #123890

Having some difficulty verifying if that fixes `phpExtensions.dom`. When merging it into staging-next:
 - On Darwin, it is a stdenv rebuild.
 - On Linux, I have to go through gnutls which fails for some reason.

😕
