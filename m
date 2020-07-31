From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: convert to python3Packages
Date: Fri, 31 Jul 2020 07:01:10 +0000
Message-ID: <93701.c666966273@nixpkgs.nixlore.dev>
In-Reply-To: <93701@nixpkgs.nixlore.dev>
References: <93701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93701#issuecomment-666966273
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch that's correct. Due to how python can only import one version of a module, introducing many versions of a given dependency is not feasible, and will likely break some users depending on which packages are introduced.
