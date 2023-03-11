From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: fix kpathsea path expansion
Date: Sat, 11 Mar 2023 19:32:58 +0000
Message-ID: <220228.r1335925999@nixpkgs.nixlore.dev>
In-Reply-To: <220228@nixpkgs.nixlore.dev>
References: <220228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220228#pullrequestreview-1335925999
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Definitely needed, regardless of how this particular bug is triggered (I am still confused by why kpathsea stat the directories when `!!` should prevent that!).

We should check if this fixes #118891 too.

Reviewed-by: xworld21 <xworld21@users.noreply.github.com>
