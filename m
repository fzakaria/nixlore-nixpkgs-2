From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: add `number`
Date: Fri, 22 Jul 2022 11:23:27 +0000
Message-ID: <181834.c1192471454@nixpkgs.nixlore.dev>
In-Reply-To: <181834@nixpkgs.nixlore.dev>
References: <181834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181834#issuecomment-1192471454
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far the option I'm leaning towards is to make `float`'s check `x: isInt x || isFloat x` (and rename `numbers` to `floats`). Does anyone strongly oppose that?
