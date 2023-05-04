From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: patch in completion scripts references to environment utilities
Date: Thu, 04 May 2023 18:05:15 +0000
Message-ID: <224474.c1535195924@nixpkgs.nixlore.dev>
In-Reply-To: <224474@nixpkgs.nixlore.dev>
References: <224474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224474#issuecomment-1535195924
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to separate the Git installed by users from the Git used only for build dependencies, anyway. This would allow us to provide much faster updates (including security updates) to the former without provoking mass rebuilds.
