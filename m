From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 13:02:05 +0000
Message-ID: <193903.c1264357448@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264357448
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MangoIV all derivations should have a pname and pname != name . I am interested in how this broke your setup ? can't you add a pname ?
