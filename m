From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builds.sr.ht doesn't work
Date: Wed, 09 Jun 2021 22:35:33 +0000
Message-ID: <126111.c858145923@nixpkgs.nixlore.dev>
In-Reply-To: <126111@nixpkgs.nixlore.dev>
References: <126111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126111#issuecomment-858145923
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the original issue was because of the buildsrht/buildssrht confusion in `srht-update-profiles`, but [Drew is saying](https://lists.sr.ht/~sircmpwn/sr.ht-discuss/%3C20210609155741.pajmqdu5qcezbsmt%40tsurf%3E) it's a one-off problem that may not be needed anymore. This patch allows the preStart to proceed even if that script fails. If this works and we see that the whole thing is not needed we can remove that part of the script.

https://github.com/tomberek/nixpkgs/commit/20cab8aad8871b8cf1e1a9e46110a569925b6e35

@misuzu: does this work for you?
