From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cocotb: 1.5.1 -> 1.5.2
Date: Thu, 20 May 2021 22:59:51 +0000
Message-ID: <116168.c845535892@nixpkgs.nixlore.dev>
In-Reply-To: <116168@nixpkgs.nixlore.dev>
References: <116168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116168#issuecomment-845535892
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cocotb` is currently broken and this would presumably bring it back for the 21.05 release. As fas as the `cocotb-bus` loop goes, it is supposedly only an optional extra and I'm not sure whether having it installed at build-time here actually gets you anything extra over the user just having both packages in their environment. See https://github.com/cocotb/cocotb/pull/2477
