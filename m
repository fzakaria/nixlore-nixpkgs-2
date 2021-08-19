From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: Allow any or no protocol
Date: Thu, 19 Aug 2021 23:23:36 +0000
Message-ID: <134782.rc692554225@nixpkgs.nixlore.dev>
In-Reply-To: <134782.rc692183581@nixpkgs.nixlore.dev>
References: <134782@nixpkgs.nixlore.dev> <134782.rc692183581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134782#discussion_r692554225
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -467,10 +467,6 @@ in
>      ];
>  
>      assertions = [
> -      {

Fair enough. What do you run dovecot on your submission and smarthost hosts for in the first place? Just auth?

The enablePAM thing might also be worth flipping the default on, but this is getting off-topic.

Back on-topic: The dovecot module has had various contributors over the years, so let's give some of the more recent ones e.g. @symphorien and @Ma27 a few days to also take a look at this. If neither of them decide to comment on this, we can probably just go ahead with it as is, since it "just" removes an assertion.
