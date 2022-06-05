From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose: default to v2
Date: Sun, 05 Jun 2022 17:40:25 +0000
Message-ID: <176217.c1146854668@nixpkgs.nixlore.dev>
In-Reply-To: <176217@nixpkgs.nixlore.dev>
References: <176217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176217#issuecomment-1146854668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this seems like the technical better approach, I just want to note that that the v1 version `docker-compose` won't work anymore after the next staging bump due to some removed dependencies as I got told by @mweinelt. So you might want to look into those as well or else there is little value in keeping v1 around.

That was a slight oversight by me and is fixed with #176311
