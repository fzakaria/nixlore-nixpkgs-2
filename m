From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add clientOnly / docker-client
Date: Thu, 27 May 2021 10:46:18 +0000
Message-ID: <124561.c849531431@nixpkgs.nixlore.dev>
In-Reply-To: <124561@nixpkgs.nixlore.dev>
References: <124561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124561#issuecomment-849531431
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For testing, we should add an option to the docker module not to add `cfg.package` to the `systemPackages`. We can then parameterize the docker test and run it with `docker-client` in `systemPackages`.

I may get to this at some point but as we'll testing the client via the podman test I think that will suffice for now.
