From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.0.1 -> 8.1.1
Date: Sun, 28 May 2023 15:45:28 +0000
Message-ID: <232531.c1566179499@nixpkgs.nixlore.dev>
In-Reply-To: <232531@nixpkgs.nixlore.dev>
References: <232531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232531#issuecomment-1566179499
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build of `curlHTTP3`.  Most likely it will need update of ngtcp2 and/or nghttp3.

EDIT: details
https://github.com/curl/curl/blob/curl-8_1_1/docs/HTTP3.md#ngtcp2-version

Hydra only has darwin logs for now, but I confirmed on linux locally:
https://hydra.nixos.org/build/221673473/nixlog/2/tail
