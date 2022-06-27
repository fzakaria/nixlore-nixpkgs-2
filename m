From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] Unbreak conan (upgrade pyjwt, conan)
Date: Mon, 27 Jun 2022 15:41:01 +0000
Message-ID: <178579.c1167512815@nixpkgs.nixlore.dev>
In-Reply-To: <178579@nixpkgs.nixlore.dev>
References: <178579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178579#issuecomment-1167512815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as i can tell, the pyjwt update should be pretty harmless: https://github.com/jpadilla/pyjwt/releases

I think I would rather see the conan bump in `release-22.05` to unbreak it, and then the pyjwt commits can target staging-22.05
