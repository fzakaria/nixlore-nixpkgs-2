From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Recursive type deprecation
Date: Wed, 05 May 2021 16:44:09 +0000
Message-ID: <99132.c832845312@nixpkgs.nixlore.dev>
In-Reply-To: <99132@nixpkgs.nixlore.dev>
References: <99132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132#issuecomment-832845312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nixpkgs, recursive types also set `name` in order to terminate. This used to only be required for documentation, but with this PR, users always need to do it.
This is an awful failure mode that does not compare favorably to use of deprecated types. It's best to revert for now.
