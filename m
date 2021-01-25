From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Mon, 25 Jan 2021 21:39:09 +0000
Message-ID: <110813.c767129931@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-767129931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still need to investigate the problem case as described in #110545, most likely caused by `zigbee2mqtt`

It is definitely zigbee2mqtt because this exact same problem happened once before.

When someone tries this with nixpkgs-review make sure to pass ``--eval local`` otherwise you are using ofborg results which do not have this problem.
