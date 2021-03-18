From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.11.3 -> 1.11.4
Date: Thu, 18 Mar 2021 01:05:56 +0000
Message-ID: <116612.c801540431@nixpkgs.nixlore.dev>
In-Reply-To: <116612@nixpkgs.nixlore.dev>
References: <116612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116612#issuecomment-801540431
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only one change seems weird to me
```
mix local.rebar] This task will now install rebar3 version 3.14.4, compiled with Erlang/OTP 21
```

I don't think we should use `mix local.rebar`.
I wonder what impact this will have if somebody is using OTP with a higher version than 21
