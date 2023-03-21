From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lfe: 1.3 -> 2.1.1
Date: Tue, 21 Mar 2023 21:21:00 +0000
Message-ID: <222411.c1478595392@nixpkgs.nixlore.dev>
In-Reply-To: <222411@nixpkgs.nixlore.dev>
References: <222411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222411#issuecomment-1478595392
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking sources, dependency `proper` used in generic is very outdated:
* Current version is 1.4.0. That supports Erlang/OTP versions 20.0 to 24.0.
  - Because of version, maybe use unstable-latest?
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/lfe/generic-builder.nix#L21
* https://github.com/proper-testing/proper
