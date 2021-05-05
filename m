From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Wed, 05 May 2021 07:54:38 +0000
Message-ID: <109561.c832489882@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-832489882
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an update, the tests are blocked by the fact that matrix python sdk which we use for tests hasn't been updated in 2 years and isn't compatible with dendrite. Matrix-nio isn't either, but I submitted an upstream patch which will fix it. https://github.com/poljar/matrix-nio/pull/254

I'm going to go ahead and open the draft PR, pending that fix being merged and the version bumped in nixpkgs.

Edit: nvm, it's merged. Now just to wait for a release.
