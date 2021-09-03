From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package-request: nodePackages.tap (node-tap)
Date: Fri, 03 Sep 2021 18:55:15 +0000
Message-ID: <136573.c912743749@nixpkgs.nixlore.dev>
In-Reply-To: <136573@nixpkgs.nixlore.dev>
References: <136573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136573#issuecomment-912743749
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/generate.sh script took hours to run and finally finished with an ENOENT error :(

I am seeing the same error when working on #135934.
Given that `generate.sh` worked fine when I did the original PR, there might be a regression in `nodePackages`...
