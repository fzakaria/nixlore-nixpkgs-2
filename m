From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP m4: propagate native dependency
Date: Thu, 31 Dec 2020 13:49:15 +0000
Message-ID: <108047.c752962890@nixpkgs.nixlore.dev>
In-Reply-To: <108047@nixpkgs.nixlore.dev>
References: <108047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108047#issuecomment-752962890
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this now fails because of missing m4.

I recall the discussion once that packages that propagate and are used natively, would have their propagated dependencies be added as native.
