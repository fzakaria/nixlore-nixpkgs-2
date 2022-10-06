From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 3.5.3 -> 3.6.0
Date: Thu, 06 Oct 2022 23:12:54 +0000
Message-ID: <194800.c1270830832@nixpkgs.nixlore.dev>
In-Reply-To: <194800@nixpkgs.nixlore.dev>
References: <194800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194800#issuecomment-1270830832
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some packages explicitly depend on it

It seems like that's mainly stuff that I (tried to) drop from nixpkgs in #150880, because it was incompatible with the `openssl_1_1` api, but was kept around/brought back, because `libressl_3_4` still had them and was supported.
