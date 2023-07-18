From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal-cli: fix missing meta.platforms preventing Hydra builds
Date: Tue, 18 Jul 2023 09:37:59 +0000
Message-ID: <243518.c1639883737@nixpkgs.nixlore.dev>
In-Reply-To: <243518@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518#issuecomment-1639883737
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think you have to set `meta.platforms` in `symlinkJoin` manually, currently it's not done.
