From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: reproducible by default?
Date: Tue, 15 Dec 2020 18:01:55 +0000
Message-ID: <106643.c745464002@nixpkgs.nixlore.dev>
In-Reply-To: <106643@nixpkgs.nixlore.dev>
References: <106643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106643#issuecomment-745464002
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it will impact users of nix-shell
> 
> Is the impact negative? I have a hard time imagining someone relying on tar putting files out of order in archives.

![workflow](https://imgs.xkcd.com/comics/workflow.png)
---

To be clear, I'm all for this change, I think it wouldn't break any reasonable expectation of what happens inside the nix build env or nix-shell. If anything I'm surprised this isn't already the default behavior.
