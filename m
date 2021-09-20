From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't install vscode
Date: Mon, 20 Sep 2021 23:00:54 +0000
Message-ID: <138729.c923415534@nixpkgs.nixlore.dev>
In-Reply-To: <138729@nixpkgs.nixlore.dev>
References: <138729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138729#issuecomment-923415534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't even look at that yet. Builds fine on Linux, for Darwin I no longer want to invest time. If you find a solution feel free to submit a PR. Maybe it is already enough to gate this part of the code behind a ``lib.optionalString stdenv.isLinux``?
