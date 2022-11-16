From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tox: 3.26.0 -> 3.27.1
Date: Wed, 16 Nov 2022 00:54:45 +0000
Message-ID: <199906.c1316107328@nixpkgs.nixlore.dev>
In-Reply-To: <199906@nixpkgs.nixlore.dev>
References: <199906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199906#issuecomment-1316107328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are absolute right. Also it often injects coverage which we do not need to generate including minimum coverage which could fail builds and sometimes linters which also could fail a build for unrelated reasons.
