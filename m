From: "ELD" <ELD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Sun, 20 Feb 2022 18:42:37 +0000
Message-ID: <160876.c1046297371@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1046297371
X-GitHub-Login: ELD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. I played around with trying to fix it and it seems like this might be an `aarch64-darwin` specific problem. #159937 fixed this issue for `x86_64-darwin`, but not for `aarch64-darwin`.
