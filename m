From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: 11.0.8+10 -> 11.0.8-ga
Date: Tue, 25 Aug 2020 16:23:41 +0000
Message-ID: <95123.c680129653@nixpkgs.nixlore.dev>
In-Reply-To: <95123@nixpkgs.nixlore.dev>
References: <95123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95123#issuecomment-680129653
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it would be nice if we understood this better.  But, I'm not sure it needs to hold up the merge either.

I think one next step to understanding it is to see if we can find out *how* the build against `+10` ends up referencing it (since nix doesn't report that to us).
