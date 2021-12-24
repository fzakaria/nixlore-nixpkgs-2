From: "Steven0351" <Steven0351@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode rust-analyzer: fix for darwin
Date: Fri, 24 Dec 2021 16:25:06 +0000
Message-ID: <151719.c1000891865@nixpkgs.nixlore.dev>
In-Reply-To: <151719@nixpkgs.nixlore.dev>
References: <151719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151719#issuecomment-1000891865
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The posted darwin build results are with sandbox enabled in nix.conf, and the issue is with being unable to access `/usr/sbin/pkgutil`.
