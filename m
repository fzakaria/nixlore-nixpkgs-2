From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Fri, 02 Oct 2020 17:25:55 +0000
Message-ID: <98915.c702859564@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#issuecomment-702859564
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, you also have to add both host and build Python as dependencies. I've added the full fix to this PR.
