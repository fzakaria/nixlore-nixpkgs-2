From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernels 2021-06-28
Date: Wed, 30 Jun 2021 16:43:20 +0000
Message-ID: <128538.c871564696@nixpkgs.nixlore.dev>
In-Reply-To: <128538@nixpkgs.nixlore.dev>
References: <128538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128538#issuecomment-871564696
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't look good to me to cherry-pick patches from different releases and mix those, as it creates confusion for the next person who is going to submit a PR with update

It would only be applied to the same series (5.12) and is an immediate revert of a regression introduced on 5.12.13; something helpful would be to leave a note regarding that but is the same thing that happened with the `rtnetlink_fix_regression_in_bridge_vlan_configuration` patch (revert of a regression introduced on 5.12.12 and fixed in 5.12.13)
