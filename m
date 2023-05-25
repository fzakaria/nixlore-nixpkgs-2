From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.hypothesis: move documentation to passthru to reduce dependencies
Date: Thu, 25 May 2023 19:02:17 +0000
Message-ID: <233447.c1563375758@nixpkgs.nixlore.dev>
In-Reply-To: <233447@nixpkgs.nixlore.dev>
References: <233447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233447#issuecomment-1563375758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure size is sometimes a factor. For example if a small optional and mostly unused feature requires 5 GBs of libraries and data files, we might add an option for it and might even disable it by default. If a feature only adds 5 KB then that can just be on all the time.
