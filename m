From: "psychosis448" <psychosis448@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure Docker proxy without configuring proxy for entire system
Date: Fri, 22 Aug 2025 20:26:39 +0000
Message-ID: <103559.c3215534996@nixpkgs.nixlore.dev>
In-Reply-To: <103559@nixpkgs.nixlore.dev>
References: <103559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103559#issuecomment-3215534996
X-GitHub-Login: psychosis448
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `virtualisation.docker.daemon.settings` to configure the docker daemon settings.

All configuration options: https://docs.docker.com/reference/cli/dockerd/#on-linux
