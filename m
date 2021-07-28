From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: force root fs type
Date: Wed, 28 Jul 2021 14:27:00 +0000
Message-ID: <131760.c888354523@nixpkgs.nixlore.dev>
In-Reply-To: <131760@nixpkgs.nixlore.dev>
References: <131760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131760#issuecomment-888354523
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with mkForce there is no way to override it if you want something else as root

But you can always `mkOverride` an `mkForce` with a value below 50, can't you?
