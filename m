From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [20.09] Switch latest kernel to 5.10
Date: Sun, 10 Jan 2021 01:25:46 +0000
Message-ID: <108609.r564821610@nixpkgs.nixlore.dev>
In-Reply-To: <108609@nixpkgs.nixlore.dev>
References: <108609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108609#pullrequestreview-564821610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff and intention LGTM

but this should target staging-20.09, as it does 1000+ rebuilds (I'm assuming most of these are kernel modules), but then we can stabilize failing modules as well.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
