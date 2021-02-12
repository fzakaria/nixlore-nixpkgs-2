From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Feb 2021 00:17:02 +0000
Message-ID: <112477.c777882442@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-777882442
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a build.nix file to make the process simpler and it includes a demonstration of the RELEASE_TMP variable. It's working great.
There are two more variables needed to run a basic release though. DATABASE_URL and SECRET_KEY
I still feel weird about encoding the DATABASE_URL on building.
Perhaps we should include something in the doc to ask users to put that variable in the dynamically configurable variables? like in config.prod.exs.
Maybe it's just me.
