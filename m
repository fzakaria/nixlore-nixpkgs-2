From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Replace VM test
Date: Tue, 23 Feb 2021 16:10:19 +0000
Message-ID: <114048.c784314911@nixpkgs.nixlore.dev>
In-Reply-To: <114048@nixpkgs.nixlore.dev>
References: <114048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114048#issuecomment-784314911
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I am being a bit pedantic here, but an `installCheckPhase` looks like "Here, we put the upstream tests", in the sense that if the software comes with a `make tests` then they are allocated to `installCheckPhase`.

But there is nothing like a Nix-specific testing area, where we can be bolder. (Well, we have the virtual machines, but as said before it is a bit huge...)
