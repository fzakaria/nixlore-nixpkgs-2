From: "endeavour" <endeavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 16 Feb 2026 11:13:32 +0000
Message-ID: <216245.c3907878502@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3907878502
X-GitHub-Login: endeavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have a typo. should be
> 
> ```diff
> - security.pam.services.greetyd.howdy.control = "sufficient"
> + security.pam.services.greetd.howdy.control = "sufficient"
> ```

Ah thanks, though I must have been half asleep when I wrote this. I realised I was actually testing it against the noctalia lock screen rather than greetd. Not quite sure how to get this configured.
