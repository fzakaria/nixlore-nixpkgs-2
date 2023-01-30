From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo: fix src URL
Date: Mon, 30 Jan 2023 08:42:17 +0000
Message-ID: <213520.r1274689227@nixpkgs.nixlore.dev>
In-Reply-To: <213520@nixpkgs.nixlore.dev>
References: <213520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213520#pullrequestreview-1274689227
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

They added a branch named the same as the tag (wtf?); use `refs/tags/${version}` rather than changing the fetcher.
