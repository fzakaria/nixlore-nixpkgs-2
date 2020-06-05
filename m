From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: add libstdc++ and libgcc_s permissions to apparmor profile
Date: Fri, 05 Jun 2020 10:03:11 +0000
Message-ID: <89530.c639382538@nixpkgs.nixlore.dev>
In-Reply-To: <89530@nixpkgs.nixlore.dev>
References: <89530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89530#issuecomment-639382538
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, simply adding `security.apparmor.enabled` makes the test fail. I just opened a different PR for that in https://github.com/NixOS/nixpkgs/pull/89532
