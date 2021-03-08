From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.26.0 -> 1.30.0
Date: Mon, 08 Mar 2021 14:33:59 +0000
Message-ID: <115421.r606354852@nixpkgs.nixlore.dev>
In-Reply-To: <115421@nixpkgs.nixlore.dev>
References: <115421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115421#pullrequestreview-606354852
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

All looks fine to me, but there's one thing if you don't mind.
A while back we had to rename `network-manager` -> `networkmanager`, because that is its actual name. It seems we didn't switch `pname` -> `networkmanager` or the path in nixpkgs. If you could do that and change the commit message it would be much appreciated.
