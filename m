From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Fri, 07 Oct 2022 21:35:28 +0000
Message-ID: <193757.c1272104808@nixpkgs.nixlore.dev>
In-Reply-To: <193757@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#issuecomment-1272104808
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> leaving this in an inbetween state

Some extraConfig options can't be converted anyway because they are used elsewhere and moving them to settings would create infinite loops (I think). Migrating too many options at once could also feel overwhelming so how I see it there is not a strong incentive to go "all the way" but feel free to push to this branch.
