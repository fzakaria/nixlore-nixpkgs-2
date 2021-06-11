From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efont-unicode: init at 0.4.2
Date: Fri, 11 Jun 2021 19:51:59 +0000
Message-ID: <126593.c859813279@nixpkgs.nixlore.dev>
In-Reply-To: <126593@nixpkgs.nixlore.dev>
References: <126593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126593#issuecomment-859813279
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm a bit confused too.

Would specifying only `xorg` in the arguments and then using `xorg.fonttosfnt` etc. be better? That doesn't list the dependencies explicitly in the arguments but I don't know if that's a real problem since they're already listed in `nativeBuildInputs`.
