From: "betawaffle" <betawaffle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Thu, 25 Jun 2020 22:42:35 +0000
Message-ID: <89453.c649853798@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-649853798
X-GitHub-Login: betawaffle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in support of this getting merged. It's very disturbing that purely module-based builds produce a different result than vendor'd builds. I think it's a failing of the go tooling, but more importantly, the deprecation of the previous `buildGoModule` means that vendoring always happens! So this seems like required functionality for when the change to vendoring becomes required.
