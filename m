From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 23 Mar 2021 16:08:25 +0000
Message-ID: <113244.c805030242@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-805030242
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying this PR right now, but I don't understand what the
> `services.sourcehut.settings.secret-key` refers to, I couldn't find
> any reference to it in the official Sourcehut example configs. The
> `srht-keygen` command only seems accept `webhook`, `network` and
> `service`.

Looking at https://git.sr.ht/~sircmpwn/core.sr.ht/tree/master/item/srht/flask.py#L246 it looks like a default or alternative for "service-key". Wasn't aware of that, so I'm removing that extra setting and constraint and simply using the service-key. Thanks
