From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript marked as unsupported on aarch64-darwin
Date: Fri, 29 Jul 2022 04:31:12 +0000
Message-ID: <183481.c1198869125@nixpkgs.nixlore.dev>
In-Reply-To: <183481@nixpkgs.nixlore.dev>
References: <183481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183481#issuecomment-1198869125
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'm not really in favor of adding `aarch64-darwin` to the package, considering that Rosetta 2 is not preinstalled on the platform. But I guess it could be fine since we did merge #178711 into nixpkgs...
