From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.docker: 4.4.4 -> 5.0.0, docker-compose: 1.28.6 -> 1.29.2
Date: Fri, 16 Jul 2021 10:06:29 +0000
Message-ID: <130322.c881333056@nixpkgs.nixlore.dev>
In-Reply-To: <130322@nixpkgs.nixlore.dev>
References: <130322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130322#issuecomment-881333056
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Looks like buildbot is broken on current master, because nix SQLAlchemy is too new, so not relevant to this PR
- dockerspawner might be flaky? - It built successfully when trying again by hand with `nix-build`, and upstream doesn't specify any version requirements for it, so I'm gonna say this can be ignored.
