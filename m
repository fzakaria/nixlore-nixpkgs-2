From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Thu, 03 Jun 2021 12:35:11 +0000
Message-ID: <124779.c853834357@nixpkgs.nixlore.dev>
In-Reply-To: <124779@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#issuecomment-853834357
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found out something interesting.
I tried removing the setup-hook for erlang, and everything still worked completely fine (to make an elixir release).
Are we sure it's even useful ?
