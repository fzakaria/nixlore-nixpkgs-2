From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.11.3 -> 1.11.4
Date: Thu, 18 Mar 2021 07:21:55 +0000
Message-ID: <116612.c801693951@nixpkgs.nixlore.dev>
In-Reply-To: <116612@nixpkgs.nixlore.dev>
References: <116612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116612#issuecomment-801693951
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should use `mix local.rebar`.
> I wonder what impact this will have if somebody is using OTP with a higher version than 21

This has no impact for people using OTP with higher versions.
It just means the shipped rebar version of `mix local.rebar` was compiled with OTP 21.

You can use Elixir 1.11.4 also compiled with OTP 2x instead compiled with the latest.
You still will get the latest Elixir 1.11.4.
