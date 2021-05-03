From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Mon, 03 May 2021 19:27:22 +0000
Message-ID: <120940.c831480002@nixpkgs.nixlore.dev>
In-Reply-To: <120940@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#issuecomment-831480002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 made proposed changes other than `network-online.target` requirement, since I would argue it's "more correct" to require it even if it strictly shouldn't be necessary.

That has nothing to do with being correct or not.  Network-online delays the start unecessary and it also does not mean you have internet connection necessarily. I am not a big fan of it and have it disabled on all my machines.
