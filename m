From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 28 Jun 2023 06:04:50 +0000
Message-ID: <239969.r1502331012@nixpkgs.nixlore.dev>
In-Reply-To: <239969@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#pullrequestreview-1502331012
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work getting this going!

I'm of the opinion we should not be overriding the build phase. Adding `pipBuildFlags` is a small change now. The downside of course is the mass rebuild making it a bit time consuming to test.
