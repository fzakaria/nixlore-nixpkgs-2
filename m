From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcaddy: 0.3.1 -> 0.3.2, add indeednotjames as maintainer
Date: Tue, 07 Feb 2023 15:39:32 +0000
Message-ID: <215133.c1420982820@nixpkgs.nixlore.dev>
In-Reply-To: <215133@nixpkgs.nixlore.dev>
References: <215133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215133#issuecomment-1420982820
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we typically include links to changelogs in bumps

I linked to the changelog in my original PR body:
 
> upstream: https://github.com/caddyserver/xcaddy/releases/tag/v0.3.2

(that release description has an auto-generated section called *Changelog*)

I just prefixed it with *upstream:* instead of *changelog:*, because I wanted to differentiate between *changelog* (as in summary, including nixpkgs-patch-stuff) and *upstream changelog* 

> upstream: https://github.com/caddyserver/xcaddy/releases/tag/v0.3.2
> 
> nixpkgs: Patches the version reporting when running `xcaddy version` to return the proper version, instead of go's default "(devel)"
> 
> note: the `vendorHash` did not change, because the project's `go.sum` didn't change either

Or did you mean the commit body? :eyes:
