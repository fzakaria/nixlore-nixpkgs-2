From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `openimagedenoise`
Date: Fri, 17 Feb 2023 18:23:08 +0000
Message-ID: <216580.c1435066905@nixpkgs.nixlore.dev>
In-Reply-To: <216580@nixpkgs.nixlore.dev>
References: <216580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216580#issuecomment-1435066905
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very likely fallout from #212787 (more precisely, commit f386825fa23a7b1e67e0c93e82bcbd318da03c86).
See also #216390 (broken in a similar fashion)

See the following Hydra failures:
- embree: https://hydra.nixos.org/build/208695406
- openimagedenoise: https://hydra.nixos.org/build/208739835

@Artturin FYI
