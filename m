From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch: install ruby bindings
Date: Sun, 16 Jan 2022 20:02:57 +0000
Message-ID: <155056.c1013942399@nixpkgs.nixlore.dev>
In-Reply-To: <155056@nixpkgs.nixlore.dev>
References: <155056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155056#issuecomment-1013942399
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how does it affect closure size ?

- withRuby: 262.6M
- without: 245M

> shouldn't it be disabled by default (ruby being less popular than e.g. python) ?

I just turned it on by default because it already being built. I don't really care that much, though another option might be to use multiple outputs?
