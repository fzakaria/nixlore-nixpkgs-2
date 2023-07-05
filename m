From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-swap: ensure monero-cli is available
Date: Wed, 05 Jul 2023 03:30:24 +0000
Message-ID: <241574.c1620966758@nixpkgs.nixlore.dev>
In-Reply-To: <241574@nixpkgs.nixlore.dev>
References: <241574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241574#issuecomment-1620966758
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this were only run in the background, then i would have added the monero dependency inside the module itself, its common to see environment.systemPackages populated there.
Since you say it can be run in the foreground as well, lets just go with this for now and we can always revisit the decision later.
