From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.25.18 -> 0.25.21
Date: Tue, 28 Jun 2022 15:41:10 +0000
Message-ID: <179404.c1168887293@nixpkgs.nixlore.dev>
In-Reply-To: <179404@nixpkgs.nixlore.dev>
References: <179404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179404#issuecomment-1168887293
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tests are failing in all platforms.
> 
> Gonna check it, seems that even with a version string in stdout, the test fails.

From the error logs, I think maybe you will need to "create" a `HOME` directory here.
