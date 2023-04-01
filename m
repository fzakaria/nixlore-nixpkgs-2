From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Sat, 01 Apr 2023 02:35:41 +0000
Message-ID: <224042.r1367797451@nixpkgs.nixlore.dev>
In-Reply-To: <224042@nixpkgs.nixlore.dev>
References: <224042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042#pullrequestreview-1367797451
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given that there's only one piece of RIME data packaged in nixpkgs, and most users do want to use it, this change is unlikely to affect many, and even if rebuild is required, the time is counted in second on a poor machine, I'm for this change. Please post a link to this issue to https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574, and call for testers in group chats to see if it works/there are better ideas than the copying.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
