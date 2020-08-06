From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Thu, 06 Aug 2020 12:22:41 +0000
Message-ID: <94783.c669894428@nixpkgs.nixlore.dev>
In-Reply-To: <94783@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#issuecomment-669894428
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh completely agree. 

Also some context about what jupyterhub is since I had some misconceptions about it as well. Jupyterhub has the unfortunate name of "jupyter" in it because it is not restricted to the python/jupyter ecosystem. It is really a standard way to `authenticate` users, `spawn` given services for those users, and manage those resources for the user. It supports authentication via ldap, oauth, pam, and othre. It `spawns` services for users RStudio, jupyter, and running desktop applications (think legacy windows applications running with wine at national labs) https://github.com/yuvipanda/jupyter-desktop-server. 

Also I have no plan to work on getting jupyterlab extensions working here but I do want to be able to support kernels in the many different languages.

cc: @kristoff3r, @MMesch, @guaraqe (hope I didn't leave anyone else out)
