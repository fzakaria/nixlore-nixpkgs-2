From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unit: Expose PHP expressions used so it can easily be accessed for configs
Date: Sun, 31 May 2020 14:14:38 +0000
Message-ID: <89224.r421498490@nixpkgs.nixlore.dev>
In-Reply-To: <89224@nixpkgs.nixlore.dev>
References: <89224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89224#pullrequestreview-421498490
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good :) This should probably be documented, though, since it's not obvious unless you look at the test. If we want to make unit nice to use, we should probably work more on the `config` parameter, however, so maybe it's best to hold off on documenting until we know if this is how it's going to work in 20.09 or not.
