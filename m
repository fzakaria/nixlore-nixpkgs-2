From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables module: absorb into firewall module, rename ruleset options
Date: Wed, 04 Oct 2023 18:42:31 +0000
Message-ID: <161428.c1747444931@nixpkgs.nixlore.dev>
In-Reply-To: <161428@nixpkgs.nixlore.dev>
References: <161428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161428#issuecomment-1747444931
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any bigger breakages or would it be possible to move to networking.nftables.enable = true; by default on 24.05 ?

What could be done is to just default make nftables default from 24.05 and keep the iptables options arround as compatibility for as long as necesarry.
