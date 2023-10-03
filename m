From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Tue, 03 Oct 2023 09:34:08 +0000
Message-ID: <212119.r1654737203@nixpkgs.nixlore.dev>
In-Reply-To: <212119@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#pullrequestreview-1654737203
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more general thing, try to use `finalAttrs` when using `stdenv.mkDerivation`, it will make it easier to override this package.
