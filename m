From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Fri, 29 Oct 2021 12:07:53 +0000
Message-ID: <121870.c954689901@nixpkgs.nixlore.dev>
In-Reply-To: <121870@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#issuecomment-954689901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's sad that this is eval-config instead of a submodule. Didn't someone try that? I'll assume it wasn't feasible for legacy reasons.

It can be done https://github.com/NixOS/nixpkgs/pull/143207, indeed avoids `eval-config.nix`. Haven't found a real reason why it shouldn't work. It seems cleaner by relying on the `evalModules` interface, which is smaller than the `eval-config.nix` interface.
