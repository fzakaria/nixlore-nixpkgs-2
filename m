From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-ce: 22.2.0 -> 22.3.0
Date: Thu, 27 Oct 2022 10:52:31 +0000
Message-ID: <198033.c1293345667@nixpkgs.nixlore.dev>
In-Reply-To: <198033@nixpkgs.nixlore.dev>
References: <198033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198033#issuecomment-1293345667
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I think I missed that. It seems to me that it should be sufficient to add `native-image-llvm-backend-installable-ce` to the products in `default.nix`? At least assuming that the new package doesn't have any additional dependencies.

No, we shouldn't. We are trying to maintain a minimal default `graalvm` derivation here, at least until we have better support for separate products (where we could compose them instead of the way that it currently is).
