From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: `exec: "k3s-server": cannot run executable found relative to current directory` with k3s_1_26
Date: Thu, 30 Mar 2023 01:02:21 +0000
Message-ID: <223766.c1489537568@nixpkgs.nixlore.dev>
In-Reply-To: <223766@nixpkgs.nixlore.dev>
References: <223766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223766#issuecomment-1489537568
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, your patch is wrong. `network-online.service` => `network-online.target`
And that won't be necessary anymore: #223823
