From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 26 Oct 2023 21:08:56 +0000
Message-ID: <216245.c1781897383@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1781897383
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply!
> These are already in the `py` definition [here](https://github.com/NixOS/nixpkgs/pull/216245/commits/2b0592eb73cd09491e4ef9fe879e2296e6d89dc7#diff-bcaa219057708d320a5e12e76453b8725be5fe6585932141ce27cfb55de4c68cR43-R50), which we use in the wrapper. Adding them to `nativeBuildInputs` or even replacing the `env python3` in the `.howdy-gtk-wrapped` file with `"${py}/bin/python3"` doesn't fix anything sadly.

Ah.. then I'm unsure then 🤷🏾‍♀️ 

> What core components?

Everything except the desktop file I was meaning.
