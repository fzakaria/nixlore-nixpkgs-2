From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Sat, 06 May 2023 12:36:27 +0000
Message-ID: <201907.c1537132995@nixpkgs.nixlore.dev>
In-Reply-To: <201907@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#issuecomment-1537132995
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > parse the old config
> 
> I'd rather stay away from trying to parse this half-specified format. At least it certainly isn't TOML.
> 
> AFAICT we're breaking BC in three ways:
> 
>     * changing `jails`' type. I think we can just append the string configurations to the end of the generated file, with appropriate section headers?

Yes, jails can now be specified either as `lines` (as before) or with the new configuration format

> Also a rudimentary test would be nice. I ran into the `null` thing below as soon as I tried creating a jail...

Done
