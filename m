From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: remove unnecessary parentheses
Date: Thu, 05 Aug 2021 14:34:14 +0000
Message-ID: <132787.c893509680@nixpkgs.nixlore.dev>
In-Reply-To: <132787@nixpkgs.nixlore.dev>
References: <132787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132787#issuecomment-893509680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason why a subshell is used here is that the other commands following this one assume you are in the root directory.
