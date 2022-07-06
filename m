From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixpacks: init at 0.1.7
Date: Wed, 06 Jul 2022 14:03:10 +0000
Message-ID: <179932.c1176262668@nixpkgs.nixlore.dev>
In-Reply-To: <179932@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932#issuecomment-1176262668
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason, on my machine it still tries to run tests. I ran gc on my nix store and didn't help. Any idea?

indeed... I will try to set `doCheck` explicitly to `false`
