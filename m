From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octoprint fails to build due to recent change in black
Date: Wed, 23 Mar 2022 06:40:20 +0000
Message-ID: <165323.c1075978355@nixpkgs.nixlore.dev>
In-Reply-To: <165323@nixpkgs.nixlore.dev>
References: <165323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165323#issuecomment-1075978355
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK black isn't used in the test pipeline. At least neither click, nor octoprint have black as a build input. 
Still, some package version of derivation seems to require black. I submitted a PR, which pins the version of black to the last working version.
