From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espup: init at 0.4.1
Date: Mon, 31 Jul 2023 09:54:43 +0000
Message-ID: <246087.c1658050437@nixpkgs.nixlore.dev>
In-Reply-To: <246087@nixpkgs.nixlore.dev>
References: <246087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246087#issuecomment-1658050437
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rec` is not considered bad, but we can usually replace it with a better construction.

Sadly, this is not available when using the `rustPlatform.buildRustPackage` wrapper.

I would leave it as it is, it's seems to be ok, I'm doing local tests and do my feedback in a couple of minutes.
