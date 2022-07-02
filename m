From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add options to control niceness and io scheduling class
Date: Sat, 02 Jul 2022 22:13:24 +0000
Message-ID: <179887.c1172970936@nixpkgs.nixlore.dev>
In-Reply-To: <179887@nixpkgs.nixlore.dev>
References: <179887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179887#issuecomment-1172970936
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should instead improve documentation on how to get the same effect by configuring the underlying service at 'systemd.services.NAME.*'? Or else we might be looking at adding these options (and more) to all services.
