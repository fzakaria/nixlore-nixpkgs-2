From: "absidue" <absidue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.18.0 -> 0.19.0
Date: Mon, 28 Aug 2023 16:42:45 +0000
Message-ID: <250484.c1696011280@nixpkgs.nixlore.dev>
In-Reply-To: <250484@nixpkgs.nixlore.dev>
References: <250484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250484#issuecomment-1696011280
X-GitHub-Login: absidue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I'm one of the people on the FreeTube team and 3 people (including the author of this pull request) have reported that your FreeTube package is broken, but don't have issues using our official releases: https://github.com/FreeTubeApp/FreeTube/issues/3953.

I don't know much about NixOS and it's packaging, however looking at your FreeTube packaging file, it looks like you are extracting our AppImage that was built with/for Electron 22.3.18 but running it with your own much newer Electron version.
