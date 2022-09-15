From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: pin to openssl_1_1
Date: Thu, 15 Sep 2022 14:07:41 +0000
Message-ID: <191184.c1248152961@nixpkgs.nixlore.dev>
In-Reply-To: <191184@nixpkgs.nixlore.dev>
References: <191184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191184#issuecomment-1248152961
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither, it is an interaction bug. [RC4 is opt-in in OpenSSL 3.0](https://wiki.openssl.org/index.php/OpenSSL_3.0#Legacy_Algorithms) but Transmission assumes it is enabled by default as it was in OpenSSL 1.1.
