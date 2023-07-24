From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xfce: add environment.xfce.excludePackages option
Date: Mon, 24 Jul 2023 02:39:56 +0000
Message-ID: <245105.c1647112674@nixpkgs.nixlore.dev>
In-Reply-To: <245105@nixpkgs.nixlore.dev>
References: <245105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245105#issuecomment-1647112674
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am fine for this, ~~did not test~~. (in https://github.com/NixOS/nixpkgs/pull/175620#discussion_r886978461 I was suggested core packages shouldn't be removed but I am not really sure what should be "core" here since people already use e.g. random WMs and panels to replace the Xfce's :upside_down_face:)

Specifically, do you think `xfce4-notifyd` can be excluded? If so, since it is in both `environment.systemPackages` and `systemd.packages` shall we exclude it in both places?
