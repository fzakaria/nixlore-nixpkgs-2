From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numberstation: 1.1.0 -> 1.2.0
Date: Thu, 22 Sep 2022 00:28:26 +0000
Message-ID: <190881.c1254363583@nixpkgs.nixlore.dev>
In-Reply-To: <190881@nixpkgs.nixlore.dev>
References: <190881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190881#issuecomment-1254363583
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into why ryantm's bot didn't do this update. https://r.ryantm.com/log/numberstation/2022-09-10.log notes "skipping because derivation has updateScript".

Per https://github.com/NixOS/nixpkgs/blob/1ec0ec75831589ff80ca91928c02e9c838b0a5b8/pkgs/development/interpreters/python/mk-python-derivation.nix#L193-L196, buildPythonApplication sets an `updateScript`.
