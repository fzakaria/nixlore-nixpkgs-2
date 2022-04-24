From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octoprint fails to build due to recent change in black
Date: Sun, 24 Apr 2022 20:26:14 +0000
Message-ID: <165323.c1107912401@nixpkgs.nixlore.dev>
In-Reply-To: <165323@nixpkgs.nixlore.dev>
References: <165323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165323#issuecomment-1107912401
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 

as I said [here](https://github.com/NixOS/nixpkgs/pull/165389#issuecomment-1079719732)  it **is** a runtime dependency. In this case `ipython`.
In any case, I would rather see https://github.com/NixOS/nixpkgs/pull/165328 move forward, which would remove most of the overrides.
