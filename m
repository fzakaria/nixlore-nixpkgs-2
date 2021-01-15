From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/docker: wait for docker service
Date: Fri, 15 Jan 2021 13:54:16 +0000
Message-ID: <109418.c760954961@nixpkgs.nixlore.dev>
In-Reply-To: <109418@nixpkgs.nixlore.dev>
References: <109418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109418#issuecomment-760954961
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, then we should change the warning for `virtualisation.docker.socketActivation` to something like "Socket activation is now the default and this option no longer has any effect", revert the fd->unix change and the changes from this PR.
