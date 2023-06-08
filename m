From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freshrss: Wait after network and database
Date: Thu, 08 Jun 2023 11:03:16 +0000
Message-ID: <231447.r1469350585@nixpkgs.nixlore.dev>
In-Reply-To: <231447@nixpkgs.nixlore.dev>
References: <231447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231447#pullrequestreview-1469350585
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

According to [your][1] [replies][2], I have some suggestions to:
1. put db and network dependencies only on `freshrss-config` and order `freshrss-updater` after `freshrss-config`
2. fix dependencies of `freshrss-updater`

Could you apply and test these suggestions?

[1]: https://github.com/NixOS/nixpkgs/pull/231447/files#r1222506377
[2]: https://github.com/NixOS/nixpkgs/pull/231447/files#r1222506619
