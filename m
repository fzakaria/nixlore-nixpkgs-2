From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synergy failed to start with `services.synergy.server.tls.cert` set.
Date: Thu, 20 Oct 2022 03:38:51 +0000
Message-ID: <196867.c1284874844@nixpkgs.nixlore.dev>
In-Reply-To: <196867@nixpkgs.nixlore.dev>
References: <196867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196867#issuecomment-1284874844
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that change `--tls-cert=~/.synergy/SSL/Synergy.pem` into `--tls-cert ~/.synergy/SSL/Synergy.pem` will make `synergys` happy.
