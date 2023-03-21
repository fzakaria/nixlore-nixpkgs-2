From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add pointer to related nix option
Date: Tue, 21 Mar 2023 21:13:59 +0000
Message-ID: <222405.c1478588500@nixpkgs.nixlore.dev>
In-Reply-To: <222405@nixpkgs.nixlore.dev>
References: <222405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222405#issuecomment-1478588500
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a clear distinction between installing docker (adding the docker package to your enclosure to use as a client when connecting to another host) and enabling the docker service, sockets, and all associated configuration. I think the description as written is misleading. Perhaps discoverability could be somehow improved, but in my opinion this isn't it.

The option description is "This option enables docker, a daemon that manages linux containers. Users in the "docker" group can interact with the daemon (e.g. to start or stop containers) using the docker command line tool."

So I modified the text accordingly. However, the main idea that I have is that it would be easier if when searching for a package we could directly see the related options. For that maybe the solution of longDescription is not the best.
