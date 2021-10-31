From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pulsectl-asyncio: init at 0.2.0
Date: Sun, 31 Oct 2021 17:35:56 +0000
Message-ID: <143906.c955762163@nixpkgs.nixlore.dev>
In-Reply-To: <143906@nixpkgs.nixlore.dev>
References: <143906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143906#issuecomment-955762163
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dali99 Thanks for the review! I think I have the first two resolved exactly as you intend. The tests require access to a running pulseaudio server though, so I think it probably doesn't make sense to run them. I added the module to `pythonImportsCheck`, which should hopefully prevent basic breakage.
