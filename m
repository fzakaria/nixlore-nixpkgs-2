From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: support basic auth in location blocks
Date: Tue, 20 Oct 2020 22:17:27 +0000
Message-ID: <101192.r513175872@nixpkgs.nixlore.dev>
In-Reply-To: <101192@nixpkgs.nixlore.dev>
References: <101192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101192#pullrequestreview-513175872
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Usually I'm a pretty big grump for passwords in the nix store, but if you're doing basic auth you probably aren't using it for real protection anyways... and I'm certainly guilty of having passwords in `httpd` configs under `/etc` that are world readable (on Debian, at least).

I guess I should whip something together for the `httpd` module so I can stay keeping up with the Joneses...

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
