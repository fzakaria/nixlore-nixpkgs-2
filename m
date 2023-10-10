From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmo: init at 0.18.4
Date: Tue, 10 Oct 2023 14:27:30 +0000
Message-ID: <257247.c1755539607@nixpkgs.nixlore.dev>
In-Reply-To: <257247@nixpkgs.nixlore.dev>
References: <257247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257247#issuecomment-1755539607
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What do you mean by the "weird format"?
> 
> The code format is not quite in the form normally used by nixpkgs. I mean parentheses and line breaks and stuff.

I use https://github.com/kamadorueda/alejandra to format my Nix code, but for as long as I remember there never really was a single consistent format defined in Nixpkgs (e.g. function import styling, many would put them on a single line, others group them by purpose, others split every line on a separate line). If there has been a particular format defined over the years that I have missed, please let me know and I will be more than happy to comply.

In fact, this was directly adapted from https://github.com/NixOS/nixpkgs/blob/fc16009786a9258644b801518168bca6beb5e69f/pkgs/development/tools/fermyon-spin/default.nix
