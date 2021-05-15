From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sat, 15 May 2021 12:32:15 +0000
Message-ID: <123046.c841652260@nixpkgs.nixlore.dev>
In-Reply-To: <123046@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#issuecomment-841652260
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I added an assertion if they both point to the same data directory

Both services still use the same port. We should change the default `paperless-ng` port from `28981` to `28982` or extend the assertion.

@Flakebi, could you address the `stdenv` warnings in https://github.com/NixOS/nixpkgs/pull/123046#issuecomment-841547587?
