From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: don't include testing tools by default
Date: Tue, 01 Dec 2020 14:18:58 +0000
Message-ID: <105559.c736580352@nixpkgs.nixlore.dev>
In-Reply-To: <105559@nixpkgs.nixlore.dev>
References: <105559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105559#issuecomment-736580352
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be enabled for https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/iwd.nix?

Yes I don't see any reason, why the module (or any ordinary user) would need the testing tools.
I am currently running my system from unstable-small with this pr on top.
