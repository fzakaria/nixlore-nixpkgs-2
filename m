From: "EmVee381" <EmVee381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET workloads fail to install
Date: Fri, 17 Jan 2025 14:59:18 +0000
Message-ID: <226107.c2598552335@nixpkgs.nixlore.dev>
In-Reply-To: <226107@nixpkgs.nixlore.dev>
References: <226107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226107#issuecomment-2598552335
X-GitHub-Login: EmVee381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Above workaround and the one posted on discourse no longer works due to a change in sdk wrapper and folder structure

Use following package directly:
pkgs.dotnetCorePackages.dotnet_8.sdk

No workaround is needed if you use it.

This package works the same way as the workaround did. I’ve been using it without any issues.
