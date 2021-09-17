From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.beautifulsoup4 fails to build on Darwin
Date: Fri, 17 Sep 2021 20:26:28 +0000
Message-ID: <137678.c922061689@nixpkgs.nixlore.dev>
In-Reply-To: <137678@nixpkgs.nixlore.dev>
References: <137678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137678#issuecomment-922061689
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar that helped a lot. Thank you! :) In my previous attempts I missed the fact that aside from `python3Packages` there is also `python3.pkgs` (which is the root definition).
