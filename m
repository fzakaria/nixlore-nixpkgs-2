From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Fri, 12 Feb 2021 08:05:47 +0000
Message-ID: <112647.c778043784@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-778043784
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your suggestions (which I support) are best served by the module system
*  the user is marked as a system user,  <-- make the option `isSystemUser` mandatory (no default)
*  if an explicit uid is used, a gid is given as well   <-- this could be a nixos module assertion

With a helper function, there is always the possibility of forgetting to use it :/
