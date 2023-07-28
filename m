From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Fri, 28 Jul 2023 18:31:52 +0000
Message-ID: <177555.c1656157392@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1656157392
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where they're injected, but you get a `none` desktop manager and a `none` window manager, and the code you linked filters out the `none+none` case. So neither set is ever empty.
