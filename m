From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] postgresql: 9.5.23 -> 9.5.24, 9.6.19 -> 9.6.20, 10.14 -> 10.15, 11.9 -> 11.10, 12.4 -> 12.5
Date: Tue, 05 Jan 2021 18:39:00 +0000
Message-ID: <108495.c754822537@nixpkgs.nixlore.dev>
In-Reply-To: <108495@nixpkgs.nixlore.dev>
References: <108495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108495#issuecomment-754822537
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* It seems as @marsam removed during the update to postgresql-10.15 the `stabilize-timetz-dst.patch` patch from @roberth . Not sure why though.
* We should look for more issues from vulnix regarding the affected CVEs
* Will re-base this against staging-20.09.
