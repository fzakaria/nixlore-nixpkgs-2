From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opcache: remove flaky test on darwin
Date: Thu, 09 Feb 2023 17:13:03 +0000
Message-ID: <215539.c1424535323@nixpkgs.nixlore.dev>
In-Reply-To: <215539@nixpkgs.nixlore.dev>
References: <215539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215539#issuecomment-1424535323
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the list of failing tests:

- Bug 66338 (Optimization binding of class constants is not safely opcacheable) [tests/bug66338.phpt]
- Bug 78106: Path resolution fails if opcache disabled during request [tests/bug78106.phpt]
- ISSUE 115 (path issue when using phar) [tests/issue0115.phpt]
- ISSUE 149 (Phar mount points not working this OPcache enabled) [tests/issue0149.phpt]
- revalidate_path 01: OPCache must cache only resolved real paths when revalidate_path is set [tests/revalidate_path_01.phpt]
