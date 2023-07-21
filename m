From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: revert change to RuntimeDirectoryMode
Date: Fri, 21 Jul 2023 17:21:38 +0000
Message-ID: <242863.c1646019933@nixpkgs.nixlore.dev>
In-Reply-To: <242863@nixpkgs.nixlore.dev>
References: <242863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242863#issuecomment-1646019933
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having slept a few nights over this I also think that the partial revert is the correct way to go: even with documentation on our side this is easy to miss (and doesn't do what the upstream docs claim), so :+1:
