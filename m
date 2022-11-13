From: "olynch" <olynch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basic flake-driven nixos system config not working
Date: Sun, 13 Nov 2022 20:52:58 +0000
Message-ID: <201076.c1312819055@nixpkgs.nixlore.dev>
In-Reply-To: <201076@nixpkgs.nixlore.dev>
References: <201076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201076#issuecomment-1312819055
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the problem; I had an infinite recursion error that was showing up as a variable undefined error with --show-trace.
