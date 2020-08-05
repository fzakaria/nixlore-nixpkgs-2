From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-gateway: init at 0.8.0
Date: Wed, 05 Aug 2020 04:08:48 +0000
Message-ID: <94693.r461325247@nixpkgs.nixlore.dev>
In-Reply-To: <94693@nixpkgs.nixlore.dev>
References: <94693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94693#pullrequestreview-461325247
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the server is just meant to be an application (E.g: `dask-server ...` ) I would prefer for it to be packaged as an application. Otherwise the use of go needs to be patched into the call sites if it's a package.
