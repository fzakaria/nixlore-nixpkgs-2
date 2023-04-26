From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Wed, 26 Apr 2023 20:31:38 +0000
Message-ID: <179752.c1524008777@nixpkgs.nixlore.dev>
In-Reply-To: <179752@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#issuecomment-1524008777
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wow great work..
> is this still a draft and not ready to merge yet?

Thanks. Cantor builds fine but labplot does not (perhaps we could just have cantor for now?)

When I rebased the branch, labplot failed to build due to a change in (i believe) kcoreaddons. So, I updated labplot to 2.10 but it had an additional dependency dbc-parser-cpp. I've gotten the dependency to build, but I am unable to get the labplot build process to detect it
