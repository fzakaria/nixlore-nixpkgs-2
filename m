From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamdeck-ui: add wrapGAppsHook dependency
Date: Sat, 23 Sep 2023 15:12:57 +0000
Message-ID: <256741.r1640914435@nixpkgs.nixlore.dev>
In-Reply-To: <256741@nixpkgs.nixlore.dev>
References: <256741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256741#pullrequestreview-1640914435
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM and everything works for me. Thank you for the PR!

I think we can leave the `streamdeckc` issue for another PR. I suspect it's just a matter of manually calling `wrapProgram` on `streamdeck`, but I'd want to be sure that `streamdeckc` doesn't actually need the wrapper.

Reviewed-by: Majiir <Majiir@users.noreply.github.com>
