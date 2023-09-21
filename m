From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add cmakeOption and cmakeBool
Date: Thu, 21 Sep 2023 17:11:41 +0000
Message-ID: <256418.c1729983685@nixpkgs.nixlore.dev>
In-Reply-To: <256418@nixpkgs.nixlore.dev>
References: <256418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256418#issuecomment-1729983685
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These vars can hold data types:

https://cmake.org/cmake/help/latest/command/set.html

It looks too gui-driven, and also too dependent on the upstream - what if this variables are truly strings that happen to act like booleans?

For now I will treat the default as STRING.
