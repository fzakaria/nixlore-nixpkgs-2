From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `substituteAll` is a terrible function and we need to stop using it / fix it
Date: Tue, 09 Apr 2024 18:18:01 +0000
Message-ID: <237216.c2045821891@nixpkgs.nixlore.dev>
In-Reply-To: <237216@nixpkgs.nixlore.dev>
References: <237216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237216#issuecomment-2045821891
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elephant in the room:
This isn't [Nix substitution](https://nixos.org/manual/nix/stable/glossary#gloss-substituter), and that's really bad for what's supposed to be a coherent ecosystem.
I think we should change Nixpkgs `substitute` to `replace` whenever we have the opportunity.
