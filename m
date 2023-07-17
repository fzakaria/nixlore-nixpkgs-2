From: "ktaf" <ktaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Mon, 17 Jul 2023 11:04:35 +0000
Message-ID: <231038.c1637903456@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1637903456
X-GitHub-Login: ktaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I've added this to the `configuration.nix`, and issue solved for me.
`  environment.etc."ppp/options".text = "ipcp-accept-remote";
`
