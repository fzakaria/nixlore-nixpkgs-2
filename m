From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papermc: 1.20.1.83 -> 1.20.2.223
Date: Thu, 12 Oct 2023 22:49:35 +0000
Message-ID: <256981.c1760474372@nixpkgs.nixlore.dev>
In-Reply-To: <256981@nixpkgs.nixlore.dev>
References: <256981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256981#issuecomment-1760474372
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> refactored to use `runCommandLocal` and `makeBinaryWrapper`

The refactor doesn't make sense to me. Why did you think a package, not a trivial command, should be written with `runCommandLocal` instead?
