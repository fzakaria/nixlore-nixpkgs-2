From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Fri, 30 Jun 2023 16:19:04 +0000
Message-ID: <182206.c1614885440@nixpkgs.nixlore.dev>
In-Reply-To: <182206@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#issuecomment-1614885440
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, yes. I have it in a flake as well so I don't depend on this being merged. I did not find another way to download the game files other than doing steamcmd in ExecStartPre.. Besides that, I don't think that would scale in nixpkgs since many games often release multiple new versions per week so the PR/commit overhead would be huge. What do you suggest going forward?
