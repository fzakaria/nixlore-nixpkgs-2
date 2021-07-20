From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.mysql-connector fails to install on macOS
Date: Tue, 20 Jul 2021 07:59:34 +0000
Message-ID: <130376.c883184162@nixpkgs.nixlore.dev>
In-Reply-To: <130376@nixpkgs.nixlore.dev>
References: <130376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130376#issuecomment-883184162
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion and I tracked the issue down to https://github.com/mysql/mysql-connector-python/commit/d1e89fd3d7391084cdf35b0806cb5d2a4b413654. I suggest to add a patch to the nixpkgs derivation, which reverses the commit.
