From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: embree 3.13.5
Date: Fri, 17 Feb 2023 18:23:52 +0000
Message-ID: <216390.c1435067653@nixpkgs.nixlore.dev>
In-Reply-To: <216390@nixpkgs.nixlore.dev>
References: <216390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216390#issuecomment-1435067653
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very likely fallout from #212787 (more precisely, commit f386825fa23a7b1e67e0c93e82bcbd318da03c86).
See also #216580 (broken in a similar fashion)

Hydra failures:
- embree: https://hydra.nixos.org/build/208695406
- openimagedenoise: https://hydra.nixos.org/build/208739835
