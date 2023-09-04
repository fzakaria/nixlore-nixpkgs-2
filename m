From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python dependencies are no longer checked
Date: Mon, 04 Sep 2023 13:30:42 +0000
Message-ID: <253131.c1705280651@nixpkgs.nixlore.dev>
In-Reply-To: <253131@nixpkgs.nixlore.dev>
References: <253131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253131#issuecomment-1705280651
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this in a context where it is bad because I have a package with `doCheck = false` (`chia`) and as a result I am able to successfully build with clearly outdated dependencies. I also don't think it is intended behavior but this could be discussed.
