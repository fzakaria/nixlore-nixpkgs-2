From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Tue, 01 Nov 2022 10:43:57 +0000
Message-ID: <176950.c1298340211@nixpkgs.nixlore.dev>
In-Reply-To: <176950@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#issuecomment-1298340211
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully tested the fetcher with a private GitLab instance and an access token for the "Reporter" role. If `fetchgit` is used (e.g. via `forceFetchGit=true;`), the token needs `read_repository` or `read_api` scope; otherwise (i.e. `fetchzip`), it needs `read_api` scope.
