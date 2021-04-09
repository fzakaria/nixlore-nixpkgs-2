From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Pop, object system with multiple-inheritance for nix
Date: Fri, 09 Apr 2021 08:29:22 +0000
Message-ID: <116275.c816516204@nixpkgs.nixlore.dev>
In-Reply-To: <116275@nixpkgs.nixlore.dev>
References: <116275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116275#issuecomment-816516204
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Infinisil, this is a major change that should be done via an RFC. In general I think we should be very careful about adding something like this, since Nixpkgs already has way too many composition/overriding mechanisms, making Nix quite hard to learn (see [Lisp Curse](http://www.winestockwebdesign.com/Essays/Lisp_Curse.html)).

Alternatively you could make it available as a flake, since that way people can use it easily without having to add it to Nixpkgs.
