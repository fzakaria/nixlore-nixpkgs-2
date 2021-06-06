From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vultr: 0.1.2 -> 1.0.1
Date: Sun, 06 Jun 2021 18:44:24 +0000
Message-ID: <125962.c855443526@nixpkgs.nixlore.dev>
In-Reply-To: <125962@nixpkgs.nixlore.dev>
References: <125962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125962#issuecomment-855443526
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess that this update will break the Home Assistant tests.

Yes - nixos x86_64:

`AttributeError: <class 'vultr.vultr.Vultr'> does not have the attribute 'server_list'`
