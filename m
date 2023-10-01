From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Sun, 01 Oct 2023 07:20:30 +0000
Message-ID: <258345.c1741987891@nixpkgs.nixlore.dev>
In-Reply-To: <258345@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#issuecomment-1741987891
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we somehow roll an epoch for tests? Like, do this janky workaround and insert a "stateVersion" equivalent thing into all the existing tests and then apply the new behaviour by default?
