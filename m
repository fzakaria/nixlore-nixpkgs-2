From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kdenlive Bug reporting instructions don't work
Date: Wed, 12 Aug 2020 10:11:03 +0000
Message-ID: <95027.c672782893@nixpkgs.nixlore.dev>
In-Reply-To: <95027@nixpkgs.nixlore.dev>
References: <95027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95027#issuecomment-672782893
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that the core file is truncated is unrelated to wrapping. Try again with `ulimit -c unlimited`. Systemd may have its own limits, I don't know.
