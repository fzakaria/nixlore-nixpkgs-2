From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Sun, 26 Jun 2022 15:34:00 +0000
Message-ID: <179159.c1166566124@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1166566124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about removing pyopenssl from urllib3 for all platforms?

Yes, we should do that but it will cause a mass rebuild and I can't assess how big the breakage will be.
