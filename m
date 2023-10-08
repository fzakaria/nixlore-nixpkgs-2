From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Sun, 08 Oct 2023 09:48:15 +0000
Message-ID: <212119.c1751979475@nixpkgs.nixlore.dev>
In-Reply-To: <212119@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#issuecomment-1751979475
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more last thing @oluceps we couldn't have detected before - the aarch64-linux build fails. You can try to fix that, and use ofborg to build on aarch64-linux, or you can add a `broken = stdenv.isAarch64;`.

If you want to use ofborg (some people don't know that), use:

@ofborg build ecc
