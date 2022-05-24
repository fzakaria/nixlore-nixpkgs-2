From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Tue, 24 May 2022 05:25:19 +0000
Message-ID: <168113.c1135424563@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1135424563
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it important to you that this makes 22.05? We can still backport this to the release branch until the actual release is cut.

I'm not sure, I guess it depends on whether you plan on backporting other fixes for powerpc64le-linux later as well.
