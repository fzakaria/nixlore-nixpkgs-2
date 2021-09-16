From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix flake not working in git repository with LFS
Date: Thu, 16 Sep 2021 18:01:56 +0000
Message-ID: <137998.c921117640@nixpkgs.nixlore.dev>
In-Reply-To: <137998@nixpkgs.nixlore.dev>
References: <137998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137998#issuecomment-921117640
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like you sometimes need to garbage collect to reproduce btw.

This may or [may not](https://github.com/NixOS/nix/issues/4313#issuecomment-893253807) be like the regular fetchers. If Nix already has the output with the right name and hash in the store, it doesn't need to fetch it again. This is usually a good thing, unless you are testing changes.
