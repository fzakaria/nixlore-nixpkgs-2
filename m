From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 13:11:09 +0000
Message-ID: <193903.c1264362146@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264362146
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and no, I can't specify `pname` alone because that will require to also specify a `version` attribute which I don't wanna track, tbh.

Alternatively `version` could be generated automatically (from the rev?) but this is more elaborate than just changing it from taking `pname` to `name`
