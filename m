From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.92.2 -> 0.95.0
Date: Fri, 18 Mar 2022 04:50:43 +0000
Message-ID: <164538.r913945195@nixpkgs.nixlore.dev>
In-Reply-To: <164538@nixpkgs.nixlore.dev>
References: <164538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164538#pullrequestreview-913945195
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, one extra note: `hugo gen autocomplete --type=<shell>` in `postInstall` needs to be `hugo completion <shell>` now, since the former command has been removed in favor of the latter (see gohugoio/hugo#8862)
