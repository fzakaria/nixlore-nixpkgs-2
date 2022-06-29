From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: detects parallels virtualization
Date: Wed, 29 Jun 2022 09:55:45 +0000
Message-ID: <179487.c1169779345@nixpkgs.nixlore.dev>
In-Reply-To: <179487@nixpkgs.nixlore.dev>
References: <179487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179487#issuecomment-1169779345
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not trivial anymore:

https://github.com/NixOS/nixpkgs/pull/179487/files#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R183

We tend to not backport systemd patches, but try to track systemd-stable.

Can you open a PR to systemd-stable to backport this?
