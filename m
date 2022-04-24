From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Sun, 24 Apr 2022 08:57:59 +0000
Message-ID: <168745.c1107795388@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#issuecomment-1107795388
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting that magma has platforms = unix, but neither cudatoolkit nor redist cuda packages are marked with darwin support

Although I think it may technically be possible to hook up NVIDIA hardware to a macOS system, I've never heard of anyone actually doing this... except maybe for kicks?
