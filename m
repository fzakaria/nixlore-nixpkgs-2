From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gitlab-container-registry: init at v3.66.0-gitlab
Date: Tue, 31 Jan 2023 08:37:15 +0000
Message-ID: <213552.c1409963903@nixpkgs.nixlore.dev>
In-Reply-To: <213552@nixpkgs.nixlore.dev>
References: <213552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213552#issuecomment-1409963903
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it is a good idea to continue using `services.dockerRegistry` for this package, as GitLab has already removed the registry mirroring aspect from it's fork. In the future the two packages will probably drift further apart from one another.
