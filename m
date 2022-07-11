From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make glxinfo an alias to mesa-demos
Date: Mon, 11 Jul 2022 12:36:44 +0000
Message-ID: <181094.c1180357490@nixpkgs.nixlore.dev>
In-Reply-To: <181094@nixpkgs.nixlore.dev>
References: <181094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181094#issuecomment-1180357490
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, looks like this doesn't work on Darwin because our mesa-demos derivation depends on osmesa, which we only build on Linux. Shouldn't be too bad to make the osmesa dependency optional (mesa-demos supports it), but I'll draft this until #181090 is merged since those two changes will conflict.
