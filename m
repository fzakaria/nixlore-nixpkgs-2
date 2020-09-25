From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Fri, 25 Sep 2020 18:31:24 +0000
Message-ID: <98299.c699086318@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-699086318
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the way to continue with this should be:
> 
>     * [ ]  figuring out how and what can be used from systemd-homed
> 
>     * [ ]  write a nixos module, which then enables the systemd-homed service
> 
>     * [ ]  write tests

I installed that systemd on my main machine xD.
I can now create users via `homectl create test` and see via `userdbctl user test` that it was created via homectl. Is this a good thing to test?
