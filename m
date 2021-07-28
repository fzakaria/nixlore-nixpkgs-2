From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traefik: 2.4.8 -> 2.4.13
Date: Wed, 28 Jul 2021 22:51:54 +0000
Message-ID: <131867.c888670944@nixpkgs.nixlore.dev>
In-Reply-To: <131867@nixpkgs.nixlore.dev>
References: <131867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131867#issuecomment-888670944
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. A tricky conundrum. Personally I'd probably do a first retry loop to get to the point where we know the service is up, but then perhaps another request that *definitely* has to pass first time?
