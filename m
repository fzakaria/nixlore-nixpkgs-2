From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Fri, 09 Apr 2021 10:25:46 +0000
Message-ID: <112322.c816585572@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-816585572
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great work on the module. Great support from upstream. Team effort. What more could you ask for? 🎆 
> 
> There are a ton of comments so I apologize if this has already been discussed... but I just wanted to confirm that everyone understands exactly what these lines implies:
> 
> ```
>         restartTriggers = [ configFile ];
>         reloadIfChanged = true; # allow reloads for more service availability
> ```
> 
> To clarify: the service will never automatically restart, even when software is upgraded. The sysadmin must manually restart the service any time the binary is updated if they want the new binary. Based on what the software does I figure I would just double check given the security implications on OS patching.

@aanderse Oh no, that's bad. Is it possible to get both behaviours so reload on configuration change and restart on binary change? I'm on my phone right now but as far as I remember the documentation of these options is pretty bad currently.
