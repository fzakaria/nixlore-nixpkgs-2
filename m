From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Wed, 24 Jul 2024 15:22:24 +0000
Message-ID: <216889.c2248293578@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#issuecomment-2248293578
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From version 3 to 4, Overleaf devs started using git dependencies with build script and without `package-lock.json`, which is not supported by `buildNpmPackage`. This complicates things, but is globally taken care of, patching git dependencies to make them local dependencies. But updating from 4 to 5, we are stuck at `npm ci`, with the `ENOTCACHED` error. If someone wants to take over they are welcome :)
