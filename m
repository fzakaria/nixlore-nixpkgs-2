From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: init at v0.2.7
Date: Wed, 05 Oct 2022 21:01:14 +0000
Message-ID: <194518.c1268970967@nixpkgs.nixlore.dev>
In-Reply-To: <194518@nixpkgs.nixlore.dev>
References: <194518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194518#issuecomment-1268970967
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only it seems that `mbedtls` (is it the package providing mbedcrypto?) does not get recognized during the build

I think it does:
```
**Run-time dependency mbedcrypto found: NO (tried pkgconfig and cmake)**
Has header "mbedtls/aes.h" : YES
Library mbedcrypto found: YES
```
The error message is weird, but the 2nd line after that says that the library was found, so I think it's fine.

> would you be maybe be ok to add you also as maintainer?

Yeah, no problem, I'm an OBS user anyway.
