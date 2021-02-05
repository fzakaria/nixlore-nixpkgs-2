From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidepid: remove module, it's broken
Date: Fri, 05 Feb 2021 16:14:16 +0000
Message-ID: <111635.c774130393@nixpkgs.nixlore.dev>
In-Reply-To: <111635@nixpkgs.nixlore.dev>
References: <111635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111635#issuecomment-774130393
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the problem is only with wayland/graphical configs, I suggest adding a warning via the module assert mechanism.
