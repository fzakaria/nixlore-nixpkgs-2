From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home Assistant NixOS test fails
Date: Sun, 27 Jun 2021 15:45:24 +0000
Message-ID: <128327.c869183784@nixpkgs.nixlore.dev>
In-Reply-To: <128327@nixpkgs.nixlore.dev>
References: <128327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128327#issuecomment-869183784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we suddenly require `setuptools` at runtime?

My guess is we always did but it was recently removed from some dependency's `propagatedBuildInputs`.
