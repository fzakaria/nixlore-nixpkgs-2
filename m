From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cut-the-crap: 1.4.2 Mark unbroken
Date: Sat, 10 Oct 2020 11:00:46 +0000
Message-ID: <100107.c706530680@nixpkgs.nixlore.dev>
In-Reply-To: <100107@nixpkgs.nixlore.dev>
References: <100107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100107#issuecomment-706530680
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that the version 2 changes should not affect the building, but I also added youtube-dl to the path which is harmless for version 1, but used if urls are provided instead of paths in version 2.
