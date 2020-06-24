From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint: freeze deps and fix build
Date: Wed, 24 Jun 2020 19:56:12 +0000
Message-ID: <91417.c649037294@nixpkgs.nixlore.dev>
In-Reply-To: <91417@nixpkgs.nixlore.dev>
References: <91417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91417#issuecomment-649037294
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elohmeier that's been an issue with that package for months.

I disabled python38 since it was causing me to not be able to review many packages.

https://github.com/NixOS/nixpkgs/commit/367193218862bb927d13e20235fb60a92fc51d9a

but was effectively reverted in https://github.com/NixOS/nixpkgs/commit/364909d53558ccd6adb5cf135992c6f318d6e80a , although i think it was able to build fine after this ... not sure when it started pausing again
