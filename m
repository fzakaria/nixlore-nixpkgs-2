From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Feb 2021 10:45:55 +0000
Message-ID: <112477.c786568166@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-786568166
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem that I see with passing the frontend before mix compile is run is that if you change something in the frontend assets, then you need to recompile your whole app, which is not ideal if you are asking me.

I understand your point with regards to breaking compatibility, and it's a good one. I feel thought that if they update their nixpkgs, they will see the breakage and they should be able to fix it? Not sure what is the best way to proceed here.
