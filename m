From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Mon, 22 May 2023 16:07:08 +0000
Message-ID: <222354.c1557500117@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1557500117
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes sense to skip the Etag if the mod time is 0 or 1 -- not sure how that'd ever be useful, but also never encountered that before :upside_down_face: 

Thanks for contributing to our project!
