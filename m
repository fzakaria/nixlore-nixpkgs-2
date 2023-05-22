From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 1.1.0 -> 1.2.0
Date: Mon, 22 May 2023 21:04:42 +0000
Message-ID: <233458.c1557994621@nixpkgs.nixlore.dev>
In-Reply-To: <233458@nixpkgs.nixlore.dev>
References: <233458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233458#issuecomment-1557994621
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably `__darwinAllowLocalNetworking = true;`?

Anyway, I think this PR is already good, as the sandbox is disabled by default on Darwin. It probably also won't be enabled in the near future, I suspect.
