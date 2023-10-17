From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.sourceSubdirs: init
Date: Tue, 17 Oct 2023 21:37:50 +0000
Message-ID: <234297.c1767230668@nixpkgs.nixlore.dev>
In-Reply-To: <234297@nixpkgs.nixlore.dev>
References: <234297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234297#issuecomment-1767230668
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Good point, indeed that's not yet possible. In the WIP PR https://github.com/NixOS/nixpkgs/pull/222981 there's a `lib.fileset.fromSource` which allows that. I'll add this to my TODO list.

Though note that for the future it would be great to have a fileset-based `lib.cleanSource` instead though.
