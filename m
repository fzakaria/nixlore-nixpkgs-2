From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Wed, 26 Jul 2023 22:28:22 +0000
Message-ID: <245440.c1652623038@nixpkgs.nixlore.dev>
In-Reply-To: <245440@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#issuecomment-1652623038
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I'm calling it a day on this for now. Thanks for the help and sorry for all the churn :)

I've added a commit to my branch which has option 3 implemented that I mentioned above (a patch which makes `tomlkit` be built with `setuptools` instead of `poetry`).

I'll squash / drop those commits depending on the solution we go with before we merge this in.
