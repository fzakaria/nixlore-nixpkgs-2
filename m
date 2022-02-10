From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: disable stack protector on aarch64-darwin
Date: Thu, 10 Feb 2022 23:03:43 +0000
Message-ID: <158992.c1035621732@nixpkgs.nixlore.dev>
In-Reply-To: <158992@nixpkgs.nixlore.dev>
References: <158992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158992#issuecomment-1035621732
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't malicious R code a problem on its own without sack smashing? I guess there could be about maliciously crafted input data to attack the standard library functions or something like that.
