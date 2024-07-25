From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kitchenowl-backend
Date: Thu, 25 Jul 2024 10:35:56 +0000
Message-ID: <240554.c2250013569@nixpkgs.nixlore.dev>
In-Reply-To: <240554@nixpkgs.nixlore.dev>
References: <240554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240554#issuecomment-2250013569
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the kitchenowl mostly packaged (kitchenowl-backend uses flask-basicauth, which is removed because unmaintained in nixpkgs but patched that out). I'm just not prepared to maintain the python packages I would need to introduce for this.

Also the lockfile is just a requirements.txt which does not have a lot of tooling in nixpkgs, but just wrote a big lists of dependencies
