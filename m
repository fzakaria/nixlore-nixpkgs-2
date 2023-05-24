From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker run --add-host=NAME:host-gateway does not work
Date: Wed, 24 May 2023 16:08:35 +0000
Message-ID: <211124.c1561483120@nixpkgs.nixlore.dev>
In-Reply-To: <211124@nixpkgs.nixlore.dev>
References: <211124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211124#issuecomment-1561483120
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have firewall enabled but Docker interface not added into [`networking.firewall.trustedInterfaces`](https://search.nixos.org/options?channel=22.11&show=networking.firewall.trustedInterfaces&from=0&size=50&sort=relevance&type=packages&query=trustedInter)?
