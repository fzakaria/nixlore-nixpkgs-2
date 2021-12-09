From: "polynomialspace" <polynomialspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir iex segfaults on Apple m1
Date: Thu, 09 Dec 2021 01:25:15 +0000
Message-ID: <130665.c989384722@nixpkgs.nixlore.dev>
In-Reply-To: <130665@nixpkgs.nixlore.dev>
References: <130665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130665#issuecomment-989384722
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random googling with links I've now cluttered and lost seems to imply this is/was an issue with Rosetta2. 

Erlang and Nix now support aarch64-darwin, and running with erlang-24.1.7 and elixir-1.13.0 natively appears to work. (Brew also reports erlang/elixir as [working](https://formulae.brew.sh/formula/elixir))

@ghedamat Do you still have this issue / have you tried reinstalling nix as aarch64-darwin?
