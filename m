From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: init at 0.17.1
Date: Thu, 28 May 2020 19:50:34 +0000
Message-ID: <89106.c635560072@nixpkgs.nixlore.dev>
In-Reply-To: <89106@nixpkgs.nixlore.dev>
References: <89106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89106#issuecomment-635560072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One missing optional dependency that sound quite important:

> WARNING: cannot pinpoint dependency: detect-character-encoding, context: /nix/store/jzbn2xqzvyxph7sjpgh26sbrz8lzr9h0-node_matrix-appservice-irc-0.17.1/lib/node_modules/matrix-appservice-irc/node_modules/irc

[...]

> npm WARN optional SKIPPING OPTIONAL DEPENDENCY: detect-character-encoding@^0.8.0 (node_modules/irc/node_modules/detect-character-encoding):
> npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/detect-character-encoding failed: cache mode is 'only-if-cached' but no cached response available.
