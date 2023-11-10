From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Fri, 10 Nov 2023 07:42:57 +0000
Message-ID: <251995.c1805243144@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1805243144
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into the issue and found out two things:

1. When I switch to `github:nixos/nixpkgs/nixos-23.05` (from `github:nixos/nixpkgs/nixos-unstable` ) it works.
2. The behavior is triggered by `enableFakechroot = true;`. When I set it to `false` the build works without issues.
