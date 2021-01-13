From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Wed, 13 Jan 2021 01:55:00 +0000
Message-ID: <108960.r566838190@nixpkgs.nixlore.dev>
In-Reply-To: <108960@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#pullrequestreview-566838190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot, this is awesome! I tested it on a GitLab CI runner and was able to run with `systemd.enableUnifiedCgroupHierarchy = true;` just fine. Also with this release, docker respects the `--iptables=false` build-time flag afaict, so this makes things easier for me as an nftables user.

Reviewed-by: ghost <ghost@users.noreply.github.com>
