From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.jupyterlab fails to build under channel nixos 22.05
Date: Sat, 16 Jul 2022 22:16:50 +0000
Message-ID: <181748.c1186308059@nixpkgs.nixlore.dev>
In-Reply-To: <181748@nixpkgs.nixlore.dev>
References: <181748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181748#issuecomment-1186308059
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jupyterlab was fixed on the master branch by cd414d016b2711f36627823f76cbef7e6ffccf85. There's now a backport PR for the fix on branch release-22.05: https://github.com/NixOS/nixpkgs/pull/181769.
