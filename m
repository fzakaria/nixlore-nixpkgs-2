From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr: add gowin arch
Date: Sat, 25 Sep 2021 16:03:06 +0000
Message-ID: <139370.r763603001@nixpkgs.nixlore.dev>
In-Reply-To: <139370@nixpkgs.nixlore.dev>
References: <139370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139370#pullrequestreview-763603001
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me! We might want to start thinking about splitting the package or at least having multiple outputs at some point as the number of huge `nextpnr-*` binaries grows, but I don't think that needs handling here.

Don't worry about the Darwin failures; that issue is breaking a ton of packages right now.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
