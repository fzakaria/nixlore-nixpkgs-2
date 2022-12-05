From: "wcole3" <wcole3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit ignore deepClone and does a shallow clone anyway
Date: Mon, 05 Dec 2022 22:10:05 +0000
Message-ID: <179788.c1338243334@nixpkgs.nixlore.dev>
In-Reply-To: <179788@nixpkgs.nixlore.dev>
References: <179788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179788#issuecomment-1338243334
X-GitHub-Login: wcole3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping to see if anyone has workarounds for this.  Some projects make use of the contents in the .git folder and without deep clones they cannot be built cleanly.  An example of a repo that makes use of the .git folder is https://github.com/PX4/PX4-Autopilot
