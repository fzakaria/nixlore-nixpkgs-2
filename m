From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] gomplate: init at 3.8.0
Date: Sun, 04 Oct 2020 15:20:39 +0000
Message-ID: <99548.c703270873@nixpkgs.nixlore.dev>
In-Reply-To: <99548@nixpkgs.nixlore.dev>
References: <99548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99548#issuecomment-703270873
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you need to declare `platforms` for `go` packages because it inherits... maybe? Someone should verify that.

@risicle it's perfectly acceptable to backport leaf packages like this during a release. There isn't any impact, like you said.
