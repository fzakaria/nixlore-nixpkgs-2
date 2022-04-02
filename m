From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: move lvm2 setup to lvm module
Date: Sat, 02 Apr 2022 23:28:29 +0000
Message-ID: <157044.r929611960@nixpkgs.nixlore.dev>
In-Reply-To: <157044@nixpkgs.nixlore.dev>
References: <157044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157044#pullrequestreview-929611960
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides that, this is probably alright. Although, in the greater scheme of things, completely replacing the [initrd with systemd in stage1](https://github.com/NixOS/nixpkgs/projects/51) is probably where we should be heading.
