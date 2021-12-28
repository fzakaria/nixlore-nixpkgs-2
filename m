From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner update to 2.286.0 with dotnet sdk 6.0
Date: Tue, 28 Dec 2021 10:34:10 +0000
Message-ID: <152387.c1002000913@nixpkgs.nixlore.dev>
In-Reply-To: <152387@nixpkgs.nixlore.dev>
References: <152387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152387#issuecomment-1002000913
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just remove the `postConfigure` hook. Also needs to ignore some new online tests: https://github.com/veehaitch/nixpkgs/commit/0c050c1ab7df76ad47514b53e800669a3e3baba5

Afterward, building works and tests pass.
