From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Mon, 18 Jul 2022 00:12:55 +0000
Message-ID: <181819.c1186638021@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1186638021
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking another set of issues:

[Errno 40] Too many levels of symbolic links
[Errno 28] No space left on device

During the creation of a bottle in this version. It is looping and eating my disk until it does not have space.

EDIT: On clean setup on new computer works like a charm, so probably something messed up between 2 different versions messing with the same bottle.
