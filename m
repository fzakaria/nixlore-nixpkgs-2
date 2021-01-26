From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Tue, 26 Jan 2021 18:12:57 +0000
Message-ID: <108598.c767729887@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-767729887
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use [x11docker](https://github.com/mviereck/x11docker) with a container of a more standard-conforming distribution like arch or ubuntu, install steam in the container and bind-mount your steam library.
(Note that x11docker requires a docker *image* with steam, not a container. So you need to install steam in the Dockerfile.)
