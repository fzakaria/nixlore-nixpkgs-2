From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: Add dataDir config option
Date: Sun, 09 Oct 2022 20:39:47 +0000
Message-ID: <195273.r1135385413@nixpkgs.nixlore.dev>
In-Reply-To: <195273@nixpkgs.nixlore.dev>
References: <195273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195273#pullrequestreview-1135385413
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use a bind mount instead, as a separate `dataDir` will not work well with `DynamicUser`´and I'm not in favor of allocating a static uid/gid for sonarr.

Read up on the discussion in the PR where this module was created: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r722317458
