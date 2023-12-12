From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 13:17:51 +0000
Message-ID: <232490.r1777449472@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#pullrequestreview-1777449472
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think, the packaging is as good as it gets.
We will maintain this mess, because we use this in multiple production scenarios. As @leoluk mentioned, there is some boilerplate but its needed for now to use netmeta without a huge patchset.

This PR introduces two new package versions, Clickhouse v23.3 and goflow2 v1. Both are currently supported and receive updates. We hope that we can remove those versions after updates of upstream.

Reviewed-by: johannwagner <johannwagner@users.noreply.github.com>
