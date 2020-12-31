From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapi: drop cross conditional on gnum4
Date: Thu, 31 Dec 2020 13:26:23 +0000
Message-ID: <108044.c752958372@nixpkgs.nixlore.dev>
In-Reply-To: <108044@nixpkgs.nixlore.dev>
References: <108044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108044#issuecomment-752958372
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just an idea - but shouldn't we just add `gnum4` to `autoreconfHook` as a dependency?

This sounds right - I wonder why it was available in non-cross builds in first place, though?
