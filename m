From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sun, 02 May 2021 15:26:14 +0000
Message-ID: <121490.c830826523@nixpkgs.nixlore.dev>
In-Reply-To: <121490@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#issuecomment-830826523
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the general idea of doing this.
> 
> However, there are some things I don't like about the current formatting:
> 
> * I don't think comments should be reformatted; they sometimes contain nix expressions, which are now flattened by the formatter (or it should be more intelligent, but I think not formatting is better)
> * I saw something where multiple values were listed like below, and the formatting got weird
> 
> packageA,
> # comment
> packageB,
> # comment
> 
> It was formatted to this:
> 
> packageA
> , # comment
> packageB
> , # comment
> 
> The comments are really not great, the second thing is less of an issue, but I'd never manually format it like that.
> 
> (This was just with a brief look, haven't looked very long at this)

That looks like https://github.com/nix-community/nixpkgs-fmt/issues/243
