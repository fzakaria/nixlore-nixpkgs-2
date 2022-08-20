From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-slick-greeter breaks my nixosConfiguration
Date: Sat, 20 Aug 2022 10:39:37 +0000
Message-ID: <187561.c1221282630@nixpkgs.nixlore.dev>
In-Reply-To: <187561@nixpkgs.nixlore.dev>
References: <187561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187561#issuecomment-1221282630
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like 29cb1c877c4b03ec4375d64aac019e5fc35c8c77 stops nixosTests.pantheon from building with the same error, and since nixosTests.pantheon is a channel blocker for nixos-unstable this will not affect nixos-unstable users [if you don't use cinnamon](https://github.com/NixOS/nixpkgs/issues/187561#issuecomment-1221258490).
