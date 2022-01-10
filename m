From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrepl: 0.4.0 -> 0.5.0
Date: Mon, 10 Jan 2022 20:47:17 +0000
Message-ID: <154312.c1009328933@nixpkgs.nixlore.dev>
In-Reply-To: <154312@nixpkgs.nixlore.dev>
References: <154312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154312#issuecomment-1009328933
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish there was a way to communicate potential issues to end users... This version contains a fix for encrypted dataset handling with placeholders, but it appears that it requires special consideration

Should that be included in the 22.05 release notes?  Similarly I was wondering if we need to mention this from the [release notes on GitHub](https://github.com/zrepl/zrepl/releases/tag/v0.5.0):

> The RPC protocol version was bumped; all zrepl daemons in a setup must be updated and restarted before replication can resume.
