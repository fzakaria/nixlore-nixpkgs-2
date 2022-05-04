From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Wed, 04 May 2022 09:14:16 +0000
Message-ID: <166229.c1117091369@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1117091369
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be worthwhile to add both a dummyCookie and a cookieFilePath argument to the mixRelease builder.

Sounds like a sensible different approach. It'd probably mean having to patch mix as described here https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1081840801 on the Elixir side. (or wrapping all the mix release builds).

@lambdadog would you be up to implement that?
