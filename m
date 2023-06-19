From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bear: fix
Date: Mon, 19 Jun 2023 09:15:57 +0000
Message-ID: <238531.c1596817942@nixpkgs.nixlore.dev>
In-Reply-To: <238531@nixpkgs.nixlore.dev>
References: <238531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238531#issuecomment-1596817942
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some of the `LD_PRELOAD` tests fail on Linux. I will try to take a look. My guess is they're failing because of Nix wrappers adding additional unexpected `exec` calls or similar.
