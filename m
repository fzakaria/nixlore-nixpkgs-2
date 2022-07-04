From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Mon, 04 Jul 2022 14:43:28 +0000
Message-ID: <179159.c1173899655@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1173899655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I think I would've preferred if an aarch64-darwin-only optionals flag made it to master first and staging then had a change to remove it for all platforms.

Then we would at least already have one merge conflict someone would need to fix again. 

> for at least a few weeks which isn't great.

pyopenssl is marked broken for aarch64-darwin since 11. May which is almost 6 weeks ago. Likely it will be fixed in a few days with #179844 already. I think we have that time now.
