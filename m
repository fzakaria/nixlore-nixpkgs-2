From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Fri, 11 Feb 2022 17:25:26 +0000
Message-ID: <158018.c1036441052@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1036441052
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be a very bad BC break, we widely rely on being able to override callPackage arguments in Nixpkgs and recommend it to users liberally so presumably it is also very common outside of Nixpkgs.

It wouldn't be any more breaking than the originally proposed solution, AFAICT.
