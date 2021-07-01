From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] vscode-extensions: auto-update many
Date: Thu, 01 Jul 2021 12:29:29 +0000
Message-ID: <127741.c872205528@nixpkgs.nixlore.dev>
In-Reply-To: <127741@nixpkgs.nixlore.dev>
References: <127741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127741#issuecomment-872205528
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamadorueda you can maybe take some inspiration from https://github.com/NixOS/nixpkgs/pull/113280 where I also wrote documentation on VSCode extensions.

For what it's worth, I'll maybe see if I can just add another shell script or so which let's users update extensions from STDIN rather than getting them from VSCode, which is a bit brittle. I think the current script doesn't even consider all possible binary names. 

So in other words, my typical use case is `"foo.bar" | update_ext` rather than always updating all of them at the same time.
