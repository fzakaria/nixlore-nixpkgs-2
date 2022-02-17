From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Thu, 17 Feb 2022 03:21:53 +0000
Message-ID: <160256.c1042533855@nixpkgs.nixlore.dev>
In-Reply-To: <160256@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#issuecomment-1042533855
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve rebased against master to fix the conflicts due to the refactor. Before I do that, I need to fix the linking problem with `wine64-preloader`. It’s linking against stuff, which it shouldn’t do, and I need to fix that to prevent everything from being broken on Darwin again.
