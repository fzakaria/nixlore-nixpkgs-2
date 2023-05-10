From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base16-builder: regenarate with nodejs_18
Date: Wed, 10 May 2023 14:01:51 +0000
Message-ID: <231069.r1420722680@nixpkgs.nixlore.dev>
In-Reply-To: <231069@nixpkgs.nixlore.dev>
References: <231069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231069#pullrequestreview-1420722680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The preferred way to package nodejs programs is now to use `buildNpmPackage`, which is easier to use and does not rely on codegen.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
