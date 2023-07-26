From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add meta.mainProgram to writeCBin, add tests
Date: Wed, 26 Jul 2023 16:33:43 +0000
Message-ID: <245524.c1652150700@nixpkgs.nixlore.dev>
In-Reply-To: <245524@nixpkgs.nixlore.dev>
References: <245524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245524#issuecomment-1652150700
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be nice if edge cases like [#234072 (comment)](https://github.com/NixOS/nixpkgs/pull/234072#issuecomment-1563557992) were also tested, since `lib.getExe` already falls back to parsing `name`

@figsoda, does [this change](https://github.com/NixOS/nixpkgs/compare/2201cd9f3092fcf930633090f144d7c0e46aa119..a6aabd9d28ea935072b4825bbc15ef7cc40e5e36) cover what you had in mind?
