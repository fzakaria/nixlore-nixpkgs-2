From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: set JAVA_HOME in wrapper to bundled version
Date: Wed, 24 Feb 2021 04:25:06 +0000
Message-ID: <112667.c784747888@nixpkgs.nixlore.dev>
In-Reply-To: <112667@nixpkgs.nixlore.dev>
References: <112667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112667#issuecomment-784747888
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another solution, and that is to use `--set-default` in `wrapProgram` to avoid overwriting the environment.
