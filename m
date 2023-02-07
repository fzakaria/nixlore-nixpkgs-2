From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple windows of nemo closing together, turns out to be crashed
Date: Tue, 07 Feb 2023 14:47:00 +0000
Message-ID: <212740.c1420896263@nixpkgs.nixlore.dev>
In-Reply-To: <212740@nixpkgs.nixlore.dev>
References: <212740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212740#issuecomment-1420896263
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding `cinnamon.nemo` to `environment.systemPackages` ([reason](https://nixos.wiki/wiki/Debug_Symbols#NixOS)) instead?
