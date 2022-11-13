From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable `nts` flags by default
Date: Sun, 13 Nov 2022 08:22:54 +0000
Message-ID: <194172.c1312669023@nixpkgs.nixlore.dev>
In-Reply-To: <194172@nixpkgs.nixlore.dev>
References: <194172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194172#issuecomment-1312669023
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... actually I misunderstood something about the `httpd` module. Maybe what I said isn't necessary... [this](https://github.com/NixOS/nixpkgs/compare/master...aanderse:nixpkgs:httpd/ztsSupport?expand=1) is what I had in mind.

First I thought "wait, how does that work? I didn't know one could read attributes sent in like that". It works because we already have the passthrou in place: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/generic.nix#L312

I think that assertion @aanderse looks great, we should include that as well.
