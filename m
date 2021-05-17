From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cask: Fix shebang of cask executable
Date: Mon, 17 May 2021 17:33:30 +0000
Message-ID: <123134.c842505538@nixpkgs.nixlore.dev>
In-Reply-To: <123134@nixpkgs.nixlore.dev>
References: <123134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123134#issuecomment-842505538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patchShebang replaced the shebang with the buildPlatform instead of the targetPlatform which means the script breaks when cross compiling.
