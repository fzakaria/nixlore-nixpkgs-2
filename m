From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cfssl: use systemd StateDirectory to provision the data directory
Date: Sat, 05 Feb 2022 23:56:18 +0000
Message-ID: <158167.c1030716210@nixpkgs.nixlore.dev>
In-Reply-To: <158167@nixpkgs.nixlore.dev>
References: <158167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158167#issuecomment-1030716210
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wonder whether it'd make sense to run `systemd-analyze verify` over all unit files we generate in a system closure.

That is a great idea!
