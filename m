From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Fri, 11 Mar 2022 10:45:10 +0000
Message-ID: <157056.c1064993971@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1064993971
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's supposed to be an end user thing!

The "end user" here can also be a colleague who think it's a good idea to extend `lib` in their organisation's NixOS modules, leaving others scratching their heads where `lib.<some-name>` comes from.

> { lib, my-lib, ... }: with lib; with my-lib; ... is just awful

Why? That's what basically every other language does: if you want something from `my-lib`, you have to import `my-lib`.
