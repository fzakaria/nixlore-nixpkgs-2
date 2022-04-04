From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 19:00:19 +0000
Message-ID: <166894.c1087905369@nixpkgs.nixlore.dev>
In-Reply-To: <166894@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#issuecomment-1087905369
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried adding the systemd directives and envoy started to die with a SIGABRT.

do you mean hardening directives? not all of them as suggested by systemd-analyze will be useful for envoy, having just a few of them would be sufficient. the Protect* options that don't impede function are usually a good start.
