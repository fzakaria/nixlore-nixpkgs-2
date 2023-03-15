From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Wed, 15 Mar 2023 18:51:05 +0000
Message-ID: <221204.c1470597591@nixpkgs.nixlore.dev>
In-Reply-To: <221204@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#issuecomment-1470597591
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed that `removePrefix` and `removeSuffix` suffered from the same problems, so I added the warning to those as well.
