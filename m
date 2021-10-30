From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Outputs seem to be writable during installCheckPhase
Date: Sat, 30 Oct 2021 16:29:39 +0000
Message-ID: <120053.c955432102@nixpkgs.nixlore.dev>
In-Reply-To: <120053@nixpkgs.nixlore.dev>
References: <120053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120053#issuecomment-955432102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash and check is less invasive than `chmod -R a-w` and more robust. Implemented in #143862
A Nix built-in mechanism may perform a bit better and may be more helpful for finding the code responsible for the problem, by raising the error immediately.
