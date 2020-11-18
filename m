From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.57 -> 3.59
Date: Wed, 18 Nov 2020 14:32:05 +0000
Message-ID: <100765.c729717552@nixpkgs.nixlore.dev>
In-Reply-To: <100765@nixpkgs.nixlore.dev>
References: <100765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100765#issuecomment-729717552
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've had some "nss only" rebuilds a while ago, when I was changing the build system to gyp and didn't get everything right on the first try. AFAIR the amount of rebuilds when just changing nss but not nss.src is at least an order of magnitude smaller.
