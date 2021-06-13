From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: increase inotify user instances
Date: Sun, 13 Jun 2021 17:37:46 +0000
Message-ID: <112472.c860246028@nixpkgs.nixlore.dev>
In-Reply-To: <112472@nixpkgs.nixlore.dev>
References: <112472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112472#issuecomment-860246028
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we not increase this globally, then?  There are many ways to use containers without using the Docker service, and I wouldn't want to see the sysctl repeated (with values that could get out of sync) in each NixOS module that can run containers.
