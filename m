From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Sun, 30 Jul 2023 20:43:33 +0000
Message-ID: <243867.r1553704571@nixpkgs.nixlore.dev>
In-Reply-To: <243867@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#pullrequestreview-1553704571
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I personally would remove the `let version = "..."; in`, since version is only used a single time.
But that's a just a stylistic choice I would prefer...
Other than that: functional I can't complain!

Thank you for implementing the changes - I'm glad we didn't had to use the patch file after all!

Reviewed-by: MayNiklas <MayNiklas@users.noreply.github.com>
