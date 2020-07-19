From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Sun, 19 Jul 2020 10:20:40 +0000
Message-ID: <91724.c660621569@nixpkgs.nixlore.dev>
In-Reply-To: <91724@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#issuecomment-660621569
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, actually because of a patch here - [bugzilla.mozilla.org/show_bug.cgi?id=1583466](https://bugzilla.mozilla.org/show_bug.cgi?id=1583466), it is actually possible to do pr. user policies.json.
> 
> But, a thing that might change this whole thin, if we are only going for policies.json here, is to use `/etc/firefox/policies/policies.json`as documented here - [mozilla/policy-templates](https://github.com/mozilla/policy-templates) , which does not require a rebuild or anything. And could be a module on its own.
> But I am unsure, if that is the goal :)
> 
> Also, supporting both would be nice, but I see the pro in both!

It could be a simple symlink to the package in that case.
