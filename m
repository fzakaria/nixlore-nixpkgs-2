From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Tue, 13 Jun 2023 03:37:40 +0000
Message-ID: <236295.c1588473488@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1588473488
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> personally it all looks good, it just depends what you want to do with the `lemmy.ui` vs `lemmy.server` thing.

It seems like Lemmy has multiple different frontends so it might technically be best to have two separate `services.lemmy` and `services.lemmy-ui` NixOS modules, but I'm not confident that's a good idea. I think making use of the existing `ui` section is reasonable.
