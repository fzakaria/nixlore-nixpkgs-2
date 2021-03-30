From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden_rs: remove failing integration test
Date: Tue, 30 Mar 2021 16:48:17 +0000
Message-ID: <118072.c810416477@nixpkgs.nixlore.dev>
In-Reply-To: <118072@nixpkgs.nixlore.dev>
References: <118072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118072#issuecomment-810416477
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The test isn't even part of the tested set, so I don't see how it could block anything.
> 
> I'm not sure what you mean by this?

The list of tests that decide whether a channel bump can occur.

https://github.com/NixOS/nixpkgs/blob/24466250ecbfa5ce0f0753324b16f5f221876f85/nixos/release-combined.nix#L36-L158
