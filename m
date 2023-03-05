From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Sun, 05 Mar 2023 23:33:43 +0000
Message-ID: <195511.c1455244694@nixpkgs.nixlore.dev>
In-Reply-To: <195511@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#issuecomment-1455244694
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deployer.system.extraDependencies = nodes.server.config.system.build.toplevel;
>   server.system.includeBuildDependencies = true;

This works when enabled on the deployer instead, which makes more sense anyway.
