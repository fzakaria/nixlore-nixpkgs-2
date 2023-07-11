From: "developer-guy" <developer-guy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange: init at 0.4.0
Date: Tue, 11 Jul 2023 08:47:23 +0000
Message-ID: <242630.c1630410613@nixpkgs.nixlore.dev>
In-Reply-To: <242630@nixpkgs.nixlore.dev>
References: <242630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242630#issuecomment-1630410613
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @emilylange, I think we just need to disable the tests since the tests (I guess?) need a shell which we don't have in the nix build environment (I guess), this is why I added `dontCheck = true`, but it didn't seem to work, could you please help me on this? Thanks in advance
