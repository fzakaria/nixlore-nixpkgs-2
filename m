From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: ensure ipv4 forwarding is enabled
Date: Sat, 08 May 2021 17:45:05 +0000
Message-ID: <122099.r655009799@nixpkgs.nixlore.dev>
In-Reply-To: <122099@nixpkgs.nixlore.dev>
References: <122099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122099#pullrequestreview-655009799
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I manually confirmed that these options are set by docker and are also not persisted properly when reloading `systemd-sysctl`.

Also @alekna you provided great steps for easily reproducing the bug.

I also manually confirmed that this fixes the problem. I would consider this a proper fix although I must say that I don't know docker nor networking that well.

Edit: I think this should get into the next stable release as this would break docker subtly on rebuilding your system.

Reviewed-by: mohe2015 <mohe2015@users.noreply.github.com>
