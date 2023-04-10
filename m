From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 10 Apr 2023 20:55:23 +0000
Message-ID: <197547.c1502310324@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1502310324
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I'm not going to feel particularly bound by the outcome. This has been open for months now and I'd like to complete this. Bikeshedding is just what it is, and "leaning into it" is perhaps rude, but I'm not going to say that because tone never comes across.

Nonetheless, there are my thoughts about the name:

> * heart `domain` (my favorite at the moment)

I'd say the domain is full scope a configuration tool (NixOS, etc), which may include multiple classes.

For instance arion has project level and container level modules: separate classes but arguably both the domain of arion.

It is not the worst name.

> * +1 `variety`

A bit too unusual.

> * eyes `flavor`

A bit too whimsical.

> * tada `style`

This suggests something superficial. Whether to omit `config` in a simple module is a matter of style. Whether you're using NixOS or nix-darwin is not. In fact, it wouldn't work at all. Like a turquoise leather jacket on a dark red sweater. Wait...

> * (grinning if you want to keep `class`)

:grinning: 

> * (confused if you have other suggestions)
> * (-1 if you don't think we should vote now)
