From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Mojolicious: 9.17 -> 9.19
Date: Fri, 04 Jun 2021 10:08:06 +0000
Message-ID: <125618.c854553489@nixpkgs.nixlore.dev>
In-Reply-To: <125618@nixpkgs.nixlore.dev>
References: <125618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125618#issuecomment-854553489
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant PR for the security fix: https://github.com/mojolicious/mojo/pull/1791

Seems to be aimed at increasing the cost of brute forcing the secret by using SHA1->SHA2 and padding the session value. Not sure of the severity, or if there is a practical attack against reasonably strong secrets. I'd say we should backport to stable anyway.
