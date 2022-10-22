From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: correctly run pytest checks
Date: Sat, 22 Oct 2022 19:31:13 +0000
Message-ID: <197201.c1287891910@nixpkgs.nixlore.dev>
In-Reply-To: <197201@nixpkgs.nixlore.dev>
References: <197201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197201#issuecomment-1287891910
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a segfault on macos 10.15, but I think it might be the fault of the `setproctitle` package, not this.
