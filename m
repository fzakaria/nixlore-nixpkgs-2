From: "cdmistman" <cdmistman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBunModules: init
Date: Sun, 17 Sep 2023 22:45:50 +0000
Message-ID: <221981.c1722587046@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981#issuecomment-1722587046
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> use fetchYarnDeps for the dependencies and then try to install with yarn and offline mirror

for clarity: do you mean you intend to remove bun from the installation process? so use it to get the locked deps but then only use yarn?
