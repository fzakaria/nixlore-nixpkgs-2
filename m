From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 17:40:47 +0000
Message-ID: <193903.c1264433465@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264433465
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I would just remove the "name" input from buildVimPlugin, what do you think ? (with some warning eventually).

As long as that doesn't force the user to specify the `version`, that's fine imho. 
Maybe you want `attrs.pname or trace "name is deprecated, use pname" (attrs.name)`
