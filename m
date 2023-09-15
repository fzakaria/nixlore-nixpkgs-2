From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add systemd hardening directives
Date: Fri, 15 Sep 2023 14:17:36 +0000
Message-ID: <255227.c1721358781@nixpkgs.nixlore.dev>
In-Reply-To: <255227@nixpkgs.nixlore.dev>
References: <255227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255227#issuecomment-1721358781
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gentoo has used these directives for many years, but I'll leave this PR as draft until I have ran this PR against my mailserver ( https://gitlab.com/simple-nixos-mailserver/nixos-mailserver ) for a bit, and thought more about the suitability of each directive.
> 
> Any early thoughts are appreciated! cc @tnias.

The options look like a subset of the ones from my earlier PR and gentoo people seem to get along with them. I don't think anything breaks, when the options are applied.

Landing a few hardening options is better than landing none.

I am in favor of getting this PR in. (after the capability thing is fixed)
