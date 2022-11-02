From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `captive-browser` does not start
Date: Wed, 02 Nov 2022 19:50:24 +0000
Message-ID: <199200.c1301153336@nixpkgs.nixlore.dev>
In-Reply-To: <199200@nixpkgs.nixlore.dev>
References: <199200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199200#issuecomment-1301153336
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you are right. If I do
```sh
sudo cp /nix/store/nbis7f5qqzzv45faqlz67dxbpack5s2r-dhcpcd.conf /etc/dhcpcd.conf
captive-browser
```
dhcpcd gets SIGSYS.
