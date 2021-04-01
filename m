From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Thu, 01 Apr 2021 15:11:01 +0000
Message-ID: <117116.c811974929@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-811974929
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolaente Like I said, I think this package is not hermetic enough. This GNU GLIBC error probably means that there is a mismatch between GLIBC versions (I am using `release-20.09`, I think most people are testing this in unstable).

This is something that should be eventually fixed, since non hermetic packages are bad since they're non reproducible.
