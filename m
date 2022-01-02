From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sun, 02 Jan 2022 18:08:03 +0000
Message-ID: <149532.c1003754036@nixpkgs.nixlore.dev>
In-Reply-To: <149532@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#issuecomment-1003754036
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> out-of-tree modules, like other user modules, are not built inside the sandbox; that is reserved for nixpkgs modules. non-nixpkgs modules also get to see all options that are currently loaded in the system, so no docs build breakages _should_ (knock wood) happen.

Right, that's a good measure that I honestly forgot about, though modules in forks are susceptible.
