From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: split documentation into separate outputs
Date: Fri, 27 May 2022 17:19:36 +0000
Message-ID: <173325.c1139826755@nixpkgs.nixlore.dev>
In-Reply-To: <173325@nixpkgs.nixlore.dev>
References: <173325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173325#issuecomment-1139826755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin Thanks for pointing this out. I totally missed those checks. Do you know why they are in status `neutral`. If a command exits with error code 1 I would consider this an error.

I don't know either. I think it is that people might think they need to support all platforms. In reality we more often then not ignore a failing pipeline and merge it anyway. Not like people could just set a platform to broken which is better anyway.
