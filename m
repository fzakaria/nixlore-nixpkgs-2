From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Thu, 11 May 2023 09:08:56 +0000
Message-ID: <231252.c1543626895@nixpkgs.nixlore.dev>
In-Reply-To: <231252@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#issuecomment-1543626895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `qtile` is really a Python application, it belongs in `python-modules`.

that is not quite true, only python library belong into pythonPackages because we loose freedom to overwrite dependencies however we like.
