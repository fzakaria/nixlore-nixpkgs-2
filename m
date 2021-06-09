From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: remove
Date: Wed, 09 Jun 2021 23:33:50 +0000
Message-ID: <126192.c858168043@nixpkgs.nixlore.dev>
In-Reply-To: <126192@nixpkgs.nixlore.dev>
References: <126192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126192#issuecomment-858168043
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If no such action exists yet, I'd really encourage to write on outside of nixpkgs and then we can just use it here?

I don't see that it would be useful anywhere else except in this repo. I also don't want to maintain an external repo for [~120 loc](https://github.com/zowoq/nixpkgs/blob/8636cb83642be8ca3468d681e399d86767474fcc/.github/workflows/rebase.yml). If it didn't need to be in `.github/workflows` to be useable as an action it would be in `maintainers/scripts`.

@domenkozar Are you going to address my initial comment in (https://github.com/NixOS/nixpkgs/pull/124560#issuecomment-849432803) asking about adding a non-default token?

If I can't get an affirmative response about that there really isn't anything else to discuss here.
