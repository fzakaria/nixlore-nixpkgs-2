From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdoptOpenJDK should build from source
Date: Wed, 01 Sep 2021 22:12:28 +0000
Message-ID: <136308.c910825183@nixpkgs.nixlore.dev>
In-Reply-To: <136308@nixpkgs.nixlore.dev>
References: <136308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136308#issuecomment-910825183
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the context -- I'll close.

I wonder if there's a useful RFC here to add an attribute to Nixpkgs that are built from source vs binary ?
I think having that distinction in the _passthru_ would be useful.

I would want to distinguish between the two since the closure produced by Nix would be "more correct".

Can Nixpkgs also not bootstrap itself with an earlier version?
Surely we can bring in another nixpkgs from a prior commit.
