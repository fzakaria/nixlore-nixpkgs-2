From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] tailscale: 1.4.4 -> 1.8.3
Date: Mon, 03 May 2021 08:50:44 +0000
Message-ID: <121400.c831120378@nixpkgs.nixlore.dev>
In-Reply-To: <121400@nixpkgs.nixlore.dev>
References: <121400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121400#issuecomment-831120378
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think af3ecb1 should not be backported; it will results in dns problems when another tool is used for managing the network. Therefore, I am still considering reverting it on master.
