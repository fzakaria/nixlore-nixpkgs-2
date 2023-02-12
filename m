From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: add package and datadir options
Date: Sun, 12 Feb 2023 18:06:22 +0000
Message-ID: <215817.r1294759163@nixpkgs.nixlore.dev>
In-Reply-To: <215817@nixpkgs.nixlore.dev>
References: <215817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215817#pullrequestreview-1294759163
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use a bind mount instead, as a separate `dataDir` will not work well with `DynamicUser`´and I'm not in favor of allocating a static uid/gid for prowlarr.

Read up on the discussion in the PR where this module was created: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r722317458
